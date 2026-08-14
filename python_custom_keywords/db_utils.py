import getpass
import json
import os
from pytz import timezone
import requests
from dotenv import load_dotenv
import mysql.connector
from robot.api.deco import keyword, library
from datetime import datetime
import sql_queries
from json_python_keywords.TestConstants import TestRailStatus


# Author: shubham tyagi
# Put all your custom keywords here
@library
class db_utils:
    def get_current_user(cls):
        return getpass.getuser()

    def create_automation_db_connection(self):
        load_dotenv()
        db_conn = mysql.connector.connect(host=os.environ.get("automationdb.host"),
                                          user=os.environ.get("automationdb.user"),
                                          password=os.environ.get("automationdb.pass"))
        return db_conn

    @keyword
    def get_data_from_db(self):
        db_conn = self.create_automation_db_connection()
        db_cursor = db_conn.cursor(dictionary=True, buffered=True)
        try:
            query = sql_queries.select_all_data_from_automation_results_table
            db_cursor.execute(query)
            result = db_cursor.fetchall()
            print(result)
            for item in result:
                print(item)
            db_cursor.close()
            db_conn.close()
        except Exception as e:
            print(e)

            db_cursor.close()
            db_conn.close()

    @keyword
    def get_testrail_id_from_db(self, test_case_title):
        db_conn = self.create_automation_db_connection()
        db_cursor = db_conn.cursor(dictionary=True, buffered=True)
        try:
            query = sql_queries.select_testrail_case_id_by_test_name_from_testrail_table.replace('testname',
                                                                                                 test_case_title)
            db_cursor.execute(query)
            result = db_cursor.fetchall()
            for item in result:
                result = item['testcase_id']
            db_cursor.close()
            db_conn.close()
        except Exception as e:
            print(e)

            db_cursor.close()
            db_conn.close()
        return result

    @keyword
    def insert_testrail_case_in_automation_db(self, test_id, test_name):

        db_conn = self.create_automation_db_connection()
        db_cursor = db_conn.cursor(dictionary=True, buffered=True)
        query = (
            "INSERT INTO automation.testrail_python_mapping(testcase_id, testcase_title_robot)" "VALUES (%s, %s)")

        print(query)
        values = (test_id, test_name)
        print(values)
        try:
            db_cursor.execute(query, values)
            db_conn.commit()
            db_cursor.close()
            db_conn.close()

        except Exception as e:
            print(e)
            db_cursor.close()
            db_conn.close()

    @keyword
    def insert_test_result_in_automation_database(self, test_name, test_desc, test_module, class_name, test_status,
                                                  exception, execution_time, project_id=468162):

        db_conn = self.create_automation_db_connection()
        db_cursor = db_conn.cursor(dictionary=True, buffered=True)
        query = (
            "INSERT INTO automation.test_results_python(name, description, module, suite_type, class, status, exception, "
            "execution_time, executed_by, created_at,project_id)" "VALUES (%s, %s,%s, %s,%s, %s,%s, %s,%s, %s,%s)")

        created_time = datetime.now(timezone("Asia/Kolkata")).strftime('%Y-%m-%d %H:%M:%S.%f')
        user_name = self.get_current_user()
        values = (
            test_name, test_desc, str(test_module), "API", class_name, test_status, exception, execution_time,
            user_name,
            created_time,project_id)
        print(values)
        try:
            db_cursor.execute(query, values)
            db_conn.commit()
            db_cursor.close()
            db_conn.close()

        except Exception as e:
            print(e)
            db_cursor.close()
            db_conn.close()

    @keyword
    def insert_test_result_in_testrail(self, test_name, test_status, exception):

        try:
            headers = json.loads(os.environ.get('testrail.api.headers'))
            testrail_case_id = self.get_testrail_id_from_db(test_name)
            # if test case is new then create test case on test rail and insert mapping in db
            if not testrail_case_id:
                # create test case on testrail
                testcase_payload = json.loads(os.environ.get('testrail.api.testcase.payload'))
                testcase_payload['title'] = test_name
                response = requests.request("POST", os.environ.get('testrail.api.testcase.url'),
                                            headers=headers,
                                            data=(json.dumps(testcase_payload)))
                print(response.content)
                testrail_case_id=response.json()['id']
                self.insert_testrail_case_in_automation_db(testrail_case_id, test_name)

            if test_status == TestRailStatus.PASS.name:
                testrail_status = TestRailStatus.PASS.value
            else:
                testrail_status = TestRailStatus.FAIL.value

            testrail_payload = json.loads(os.environ.get('testrail.api.testrun.payload'))
            testrail_payload['status_id'] = testrail_status
            testrail_payload['comment'] = exception
            response = requests.request("POST", os.environ.get('testrail.api.testrun.url').replace('test_case_id',
                                                                                                   str(testrail_case_id)),
                                        headers=headers,
                                        data=(json.dumps(testrail_payload)))
            print(response.content)

        except Exception as e:
            print(e)
