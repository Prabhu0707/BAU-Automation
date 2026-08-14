import os
import sys
import pathlib
import requests
import datetime
import random
import string
import json
import re
import time
#import datetime
from datetime import datetime
datetime.now()  # ✅ Clean an
import base64
from robot.libraries.BuiltIn import BuiltIn
from slack_sdk import WebClient
from slack_sdk.errors import SlackApiError
from jproperties import Properties
from robot.api.deco import keyword
from dotenv import load_dotenv
# from property_file import property_file
from datetime import timedelta
from time import gmtime, strftime
from faker import Faker


# Author: shubham tyagi
# Put all your utilities here that require programmatic approach
class test_utils:

    @keyword
    def load_env(self):
        """ load the .env file
        e.g: load_env
        """

        env = os.environ.get('ENV', "stage")
        print(env)
        env_file = ""
        if env == 'stage':
            env_file = 'stage.env'
        elif env == 'prod':
            env_file = 'prod.env'

        # load_dotenv(pathlib.Path().resolve().joinpath("envResources").joinpath(env_file).absolute())
        load_dotenv(dotenv_path=os.getcwd() + '/resources/envResources/' + env_file)
        print('************'+env_file)
    # @classmethod
    # def generate_auth_token(cls):
    #     user_details = {"email": property_file.get_studio_username(), "password": property_file.get_studio_password()}
    #     response = requests.post(property_file.get_pb_api_base_url + "/users/sign_in", params=user_details)
    #     response_json = response.json()
    #     token = response_json["user"]["authtoken"]
    #     print("Token =" + token)
    #     return token

    @classmethod
    def get_time_stamp(cls):
        ct = str(datetime.datetime.now())
        ct = ct.replace("-", "").replace(" ", "")
        ct = ct[0:10]
        return ct

    @classmethod
    def get_random_build_card_name(cls):
        prefix = "test99int_internal"
        return prefix + test_utils.get_time_stamp()

    @classmethod
    @keyword
    #@keyword
    def get_random_email(cls, prefix="Test", postfix="wattmonk.com"):
        short_time = datetime.now().strftime("%H%M%S")  # Just time: HHMMSS
        return f"{prefix}{short_time}@{postfix}"
    #def get_random_email(cls,prefix="Testing",  postfix="wattmonk.com"):
        #return f"{prefix}{test_utils.get_time_stamp(cls)}@{postfix}"

    @classmethod
    @keyword
    def get_random_name_in_pb(cls):
        res = ''.join(random.choices(string.ascii_uppercase, k=6))
        return res;

    @classmethod
    def get_random_SourceModelGuidForPotentials(cls):
        res = random.randint(80000000, 900000000)
        res = str(res)
        return res

    @classmethod
    def get_randomLettersForEmail(self, y):
        return ''.join(random.choice(string.ascii_lowercase) for x in range(y))

    @classmethod
    def get_random_builderUserID(cls):
        res = random.randint(10000, 90000)
        res = str(res)
        return res

    @classmethod
    def get_random_priceValueInDecimals(cls):
        res = random.randint(1000, 9000) / 10
        res = str(res)
        return res

    @keyword
    def is_production_environment(self):
        result=False
        env = os.environ.get('ENV')
        if 'prod' in env.lower():
            result=True
        return result

    @keyword
    def write_project_name_to_file(self):
        username=BuiltIn().get_variable_value("${user_email_used}")
        bcard_name=BuiltIn().get_variable_value("${build_card_name_used}")
        with open("project_names.txt", "a") as project:
            project.write(username+','+bcard_name+'\n')

    @keyword
    def is_s4_env(self):
        result=True
        # env = os.environ.get('ENV')
        # if 'stage' in env.lower():
        #     result=True
        return result
    
    @keyword
    def load_env(self):
        """ load the .env file
        e.g: load_env
        """

        env = os.environ.get('ENV', "stage")
        print(env)
        env_file = ""
        if env == 'stage':
            env_file = 'stage.env'
        elif env == 'prod':
            env_file = 'prod.env'

        # load_dotenv(pathlib.Path().resolve().joinpath("envResources").joinpath(env_file).absolute())
        load_dotenv(dotenv_path=os.getcwd() + '/resources/envResources/' + env_file)
        print('************'+env_file)
        ###########360 code#############

    @keyword
    def get_time_stamp(self):
        ct = str(datetime.datetime.now())
        ct = ct.replace("-", "").replace(" ", "")
        ct = ct.replace(":", "").replace(" ", "")
        ct = ct.replace(".", "")
        # ct = ct[0:10]
        return ct

    @keyword
    def extract_amount_from_text(self,text):
        amount = re.sub(r"[^0-9.]", "",text)
        if amount=="":
            return 0
        elif amount.startswith('.'):
            amount = amount[1:]
            return amount
        else:
            amount = str(amount)
            return amount

    @classmethod
    def get_today_date(cls):
        ct = datetime.datetime.now()
        # convert to string
        date_time_str = ct.strftime("%d-%m-%Y")
        # print('DateTime String:', date_time_str)
        return date_time_str

    @keyword
    def get_random_name(self):
        prefix = "test99int_internal"
        random_name = prefix + test_utils.get_time_stamp(self)
        print("random name=" + random_name)
        return random_name

    @classmethod
    def random_string(cls, size=6, chars=string.ascii_uppercase + string.digits):
        return ''.join(random.choice(chars) for _ in range(size))

    @keyword
    def get_first_day_of_month(self):
        ct = datetime.datetime.today()
        ct = ct.replace(day=1)
        date_time_str = ct.strftime("%Y-%m-%d")
        # print(date_time_str)
        return date_time_str

    @keyword
    def get_today_date_reverse_format(self):
        ct = datetime.datetime.today()
        date_time_str = ct.strftime("%Y-%m-%d")
        return date_time_str

    #############studio code#############

    # @classmethod
    # def generate_auth_token(cls):
    #     password = property_file.get_studio_password()
    #     user_details = {
    #         "email": property_file.get_studio_username(), "password": password}
    #     response = requests.post(property_file.get_studio_api_base_url(
    #     ) + "/users/sign_in", params=user_details)
    #     response_json = response.json()
    #     print(response.json())
    #     token = response_json["user"]["authtoken"]
    #     print("Token =" + token)
    #     return token

    @classmethod
    def get_time_stamp_for_bcard(cls):
        ct = str(datetime.datetime.now())
        ct = ct.replace("-", "").replace(" ", "")
        ct = ct[0:10]
        return str(ct)

    @classmethod
    def get_time_stamp_for_user(cls):
        return test_utils.get_current_timestamp()

    @classmethod
    def get_random_build_card_name(cls):
        prefix = "test99intinternal"
        return prefix + test_utils.get_current_timestamp()

    @classmethod
    def get_random_user_name(cls):
        prefix = "test99Auto"
        return prefix + test_utils.get_time_stamp_for_user() + "@builderai.msdc.co"

    @classmethod
    def generate_random_alphabets(cls):
        return ''.join(random.choice(string.ascii_letters) for x in range(9))

    @classmethod
    def get_random_first_name(cls):
        prefix = "testAuto"
        return prefix + test_utils.generate_random_alphabets()

    @classmethod
    def get_current_timestamp(cls):
        ct = str(datetime.datetime.now())
        ct = ct.replace("-", "").replace(" ", "")
        ct = ct[0:16]
        ct = ct.replace(":", "").replace(" ", "")
        return ct

    @classmethod
    def sort_dic_by_values_asc(cls, dic):
        sortedByValueAsc = {key: value for key,
        value in sorted(dic.items(), key=lambda kv: kv[1])}
        return sortedByValueAsc

    @classmethod
    def sort_dic_by_values_dsc(cls, dic):
        sortedByValueDsc = {key: value for key, value in sorted(
            dic.items(), key=lambda kv: kv[1], reverse=True)}
        return sortedByValueDsc

    @classmethod
    def roundOff(cls, num):
        return round(num)

    ############Bhome utils#############

    @keyword
    def get_request(self, api, headers):
        response = requests.get(api, headers)
        response_json = response.json()
        return response_json

    @keyword
    def post_request(self, api, headers, data, cookies=None):
        response = requests.post(api, headers=headers, data=data, cookies=cookies)
        response_json = response.json()
        return response_json

    @keyword
    def post_request_js_param(self, api, headers, data, cookies=None):
        response = requests.post(api, headers=headers, json=data, cookies=cookies)
        response_json = response.json()
        return response_json

    @keyword
    def get_time_stamp(self):
        ct = str(datetime.datetime.now())
        ct = ct.replace("-", "").replace(" ", "")
        ct = ct.replace(":", "").replace(" ", "")
        ct = ct.replace(".", "")
        # ct = ct[0:10]
        return ct

    @keyword
    def get_day_date_time_in_gmt(self):
        ct = time.strftime("%a, %d %b %Y %I:%M:%S %p %Z", time.gmtime())
        return ct
    # print("\nGMT: "+time.strftime("%a, %d %b %Y %I:%M:%S %p %Z", time.gmtime()))
    # print("Local: "+strftime("%a, %d %b %Y %I:%M:%S %p %Z\n"))


    @keyword
    def get_today_date(self):
        ct = datetime.datetime.now()
        # convert to string
        date_time_str = ct.strftime("%d-%m-%Y")
        # print('DateTime String:', date_time_str)
        return date_time_str

    @classmethod
    @keyword
    def get_root_folder(cls):
        root_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
        return root_dir

    @keyword
    def random_string(self, size=6, chars=string.ascii_uppercase + string.digits):
        return ''.join(random.choice(chars) for _ in range(size))

    @keyword
    def project_id_filter(self, response_js: dict, num, var):
        global project_id
        num = int(num)
        for i in range(0, num):
            value = response_js['data']['projects'][i]['name']
            if value[:10] in var:
                project_id = response_js['data']['projects'][i]['id']
                break
        return project_id

    @keyword
    def bhome_360_feature_values_check(self, resp_B360: list, resp_bhome: list):
        features_not_listed_in_bhome = []
        features_360_len = len(resp_B360)
        features_bhome_len = len(resp_bhome)
        for i in range(0, features_360_len):
            feature_id_b360 = resp_B360[i]['builder_feature_id']
            feature_name_b360 = resp_B360[i]['name']
            for j in range(0, features_bhome_len):
                feature_id_bhome = resp_bhome[j]['builder_feature_id']
                if feature_id_bhome == feature_id_b360:
                    feature_name_bhome = resp_bhome[j]['feature_name']
                    assert feature_name_bhome == feature_name_b360
                    break
            else:
                features_not_listed_in_bhome.append(feature_name_b360 + ' not available in bhome')
        features_not_listed_in_bhome_len = len(features_not_listed_in_bhome)
        if features_not_listed_in_bhome_len > 0:
            features_not_listed_in_bhome_str = '\n'.join(features_not_listed_in_bhome)
            print(features_not_listed_in_bhome_str)
        else:
            print('All features are asserted successfully')
        return features_not_listed_in_bhome_len

    @keyword
    def get_random_available_slot(self, response_js: dict):
        l1 = []
        for i in range(0, len(response_js['data'])):
            len_var = len(response_js['data'][i])
            for j in range(0, len_var):
                len_tt = len(response_js['data'][i]['time'])
                if len_tt == 1:
                    l1.append(response_js['data'][i]['time'][0]['start_time'])
                    break
                else:
                    l1.append(response_js['data'][i]['time'][j]['start_time'])
        # print("List value after sliciing : ")
        # l1 = l1[28:]
        print(l1)
        return l1[random.randint(0, len(l1) - 1)]

    @keyword
    def extract_date(self, str_var):
        print(str_var)
        return str_var[0:10]

    @keyword
    def book_spec_call_slot(self, url, payload, headers, get_request_response):
        print("inside keyword")
        print(url)
        print(payload)
        print(headers)
        print(get_request_response)
        jLoad = json.dumps(payload)
        # headers = json.loads(headers)
        response = requests.post(url, headers=headers, data=jLoad)
        print(response.json())
        count = 0
        print(response.status_code)
        # return response.json()
        if response.status_code == 201:
            response_json = response.json()
            print("inside if")
            return response_json
        else:
            while response.status_code != 201:
                print("inside else")
                slot = test_utils.get_random_available_slot(self, get_request_response)
                print(slot)
                payload["calender_booking"]["start_time_slot"] = slot
                jLoad = json.dumps(payload)
                response = requests.post(url, headers=headers, data=jLoad)
                print(response.json())
                print(response.status_code)
                if response.status_code == 201:
                    return response.json()
                else:
                    count += 1
                    if count == 50:
                        print("Spec call could not be booked due to no available slot after " + str(count) + " retries")
                        break

    @keyword
    def is_equal(self, a, b):
        if a.__class__ == list and b.__class__ == list:
            if a.sort() == b.sort():
                assert True
            else:
                assert False
        else:
            if str(a) == str(b):
                print(str(a) + " matches with " + str(b))
                assert True
            else:
                print(str(a) + " dosen't matches with " + str(b))
                assert False

    @keyword
    def get_range(self, start: int, end: int):
        rang = range(start, end + 1)
        return list(rang)

    @keyword
    def add_business_days(self, num_days, date_format, subtract=False):
        """
        This will count only Monday to Friday
        :param subtract: to subtract from current date
        :param num_days: eg 10
        :param date_format: eg %d/%m/%Y
        :return:
        """
        current_date = datetime.datetime.now()
        count = 0
        while count < num_days:
            if subtract == True:
                current_date -= timedelta(days=1)
            else:
                current_date += timedelta(days=1)
            if current_date.weekday() < 5:
                count += 1
        return current_date.strftime(f'{date_format}')
    
    @keyword
    def get_random_element_from_sequence(self, seq):
        return random.choice(seq)
    
    @keyword
    def get_random_index_from_sequence_length(self, seq):
        return random.randint(0,len(seq))

    @keyword
    def update_build_card_phase_id(self, data, index, new_id):
        data["build_phase_data"][index]["build_card_phase_id"] = new_id
        return data
    
    @keyword
    def convert_date_to_format(self, data):
        dt_object = datetime.datetime.strptime(data, "%Y-%m-%d")
        return dt_object.strftime("%B %d, %Y")
        # return data.strftime("%B %d, %Y")
    
    @keyword
    def buildcard_clone(self, uniq_code,auth_token):

        url = "https://engineer-ai-backend-beta.studio.stage.eastus.az.svc.builder.ai/build_cards/"
        url = url + uniq_code + "/duplicate"
        print(url)

        payload = {}
        headers = {
            'accept': 'application/json, text/plain, */*',
            'authtoken': auth_token,
            'content-type': 'text/plain',
        }

        response = requests.request("POST", url, headers=headers, data=payload)
        if response.status_code == 200:
            print(response.json())
            return response.json()
        else:
            return response.status_code
    
    @keyword
    def read_slack_message(self,slack_token,channel_id):
        client = WebClient(token=slack_token)
        try:
            # Call the conversations.history method with limit=1 to get the latest message
            result = client.conversations_history(channel=channel_id, limit=1)

            # Check if API call was successful
            if result['ok']:
                messages = result['messages']
                if messages:
                    latest_message = messages[0]
                    print(f"Latest Message: {latest_message.get('text')}")
                    return str(latest_message)
                else:
                    print("No messages found in the channel.")
            else:
                print(f"Error: {result['error']}")

        except SlackApiError as e:
            print(f"Error: {e.response['error']}")

    @keyword
    def write_message_to_slack(self,slack_token,channel_id,message):
        client = WebClient(token=slack_token)

        try:
            # Call the chat.postMessage method with the channel ID and message text
            result = client.chat_postMessage(channel=channel_id, text=message)

            # Check if the message was sent successfully
            if result['ok']:
                print("Message sent successfully")
            else:
                print(f"Error: {result['error']}")

        except SlackApiError as e:
            print(f"Error: {e.response['error']}")

    @keyword
    def get_alloation_end_date_brat(self,project_id,start_date,b360_auth_token):
        url = "https://api-staging-pmdashboard.engineer.ai/api/v1/pm/allocations/allocation_end_date"
        payload = json.dumps({
        "allocation": {
        "allocation_type": "brat",
        "project_id": project_id,
        "skill_to_assign": "Rails/ROR",
        "allocation_start_date": start_date,
        "ignored_developers": None,
        "swimlane_team_mapping": [
          0
        ],
        "region_filter": None,
        "feature_ids": [
        2446,
        2979
        ],
        "language_preference": "English"
        }
        })
        headers = {
        'accept': 'application/json, text/plain, */*',
        'auth-token': b360_auth_token,
        'content-type': 'application/json',
        'partner-code': 'e-ai',
        }

        response = requests.request("POST", url, headers=headers, data=payload)
        print(response.text)
        assert response.status_code==200
        return response.json()


    @keyword
    def allocate_developer_brat_py(self,response_js,project_id,b360_auth_token,start_date,feature_1,feature_2):
        url = "https://api-staging-pmdashboard.engineer.ai/api/v1/pm/allocations/create_multiple_allocations"
        payload = {'allocations[][start_date]': start_date,
        'allocations[][end_date]': response_js['data'][0]['end_date'],
        'allocations[][cost_type]': 'demand',
        'allocations[][max_cost]': response_js['data'][0]['on_demand_price'],
        'allocations[][skills][]': 'Rails/ROR',
        'allocations[][purpose]': 'Client',
        'project[projects_brief]': 'test99test99test99test99test99test99test99test99',
        'allocations[][task]': 'test99test99test99test99test99test99test99test99',
        'allocations[][developer_uuid]': response_js['data'][0]['developer_id'],
        'allocations[][project_id]': project_id,
        'allocations[][user_id]': '121',
        'allocations[][capacity_partner_uuid]': response_js['data'][0]['capacity_partner_uuid'],
        'allocations[][expertise]': response_js['data'][0]['expertise'],
        'allocations[][score_card]': response_js['data'][0]['score_card'],
        'allocations[][language_preference]': 'English',
        'allocations[][feature_ids][]': feature_1,
        'allocations[][feature_ids][]': feature_2,
        'allocations[][start_date]': start_date,
        'allocations[][end_date]': response_js['data'][1]['end_date'],
        'allocations[][cost_type]': 'demand',
        'allocations[][max_cost]': response_js['data'][1]['on_demand_price'],
        'allocations[][skills][]': 'Rails/ROR',
        'allocations[][purpose]': 'Client',
        'project[projects_brief]': 'test99test99test99test99test99test99test99test99',
        'allocations[][task]': 'test99test99test99test99test99test99test99test99',
        'allocations[][developer_uuid]': response_js['data'][1]['developer_id'],
        'allocations[][project_id]': project_id,
        'allocations[][user_id]': '121',
        'allocations[][capacity_partner_uuid]': response_js['data'][1]['capacity_partner_uuid'],
        'allocations[][expertise]': response_js['data'][1]['expertise'],
        'allocations[][score_card]': response_js['data'][1]['score_card'],
        'allocations[][language_preference]': 'English',
        'allocations[][feature_ids][]': feature_1,
        'allocations[][feature_ids][]': feature_2,
        'allocations[][start_date]': start_date,
        'allocations[][end_date]': response_js['data'][2]['end_date'],
        'allocations[][cost_type]': 'demand',
        'allocations[][max_cost]': response_js['data'][2]['on_demand_price'],
        'allocations[][skills][]': 'Rails/ROR',
        'allocations[][purpose]': 'Client',
        'project[projects_brief]': 'test99test99test99test99test99test99test99test99',
        'allocations[][task]': 'test99test99test99test99test99test99test99test99',
        'allocations[][developer_uuid]': response_js['data'][2]['developer_id'],
        'allocations[][project_id]': project_id,
        'allocations[][user_id]': '121',
        'allocations[][capacity_partner_uuid]': response_js['data'][2]['capacity_partner_uuid'],
        'allocations[][expertise]': response_js['data'][2]['expertise'],
        'allocations[][score_card]': response_js['data'][2]['score_card'],
        'allocations[][language_preference]': 'English',
        'allocations[][feature_ids][]': feature_1,
        'allocations[][feature_ids][]': feature_2
        }
        files=[

        ]
        headers = {
            'accept': 'application/json, text/plain, */*',
            'auth-token': b360_auth_token,
            'partner-code': 'e-ai'
        }
        response = requests.request("POST", url, headers=headers, data=payload, files=files)
        print(response.text)

    
    @keyword
    def apply_promo(self,base_url,auth_token,bcard_id):
        # url = "https://engineer-ai-backend-beta.studio.stage.eastus.az.svc.builder.ai/promotion/fetch_promotion_details?promo_code=5per100&build_card_id=1517428&weeks=15"
        url = base_url + "promotion/fetch_promotion_details?promo_code=5per100&build_card_id="+ bcard_id +"&weeks=15"
        payload = {}
        headers = {
            'Accept': 'application/json, text/plain, */*',
            'authtoken': auth_token
        }
        response = requests.request("GET", url, headers=headers, data=payload)
        assert response.status_code == 200
        print(response.text)

    @keyword
    def promo_apply(self,auth_token,build_card_id,buildcard_name):
        url = "https://engineer-ai-backend-beta.studio.stage.eastus.az.svc.builder.ai/api/v2/build_cards/"+build_card_id
        build_card_id = int(build_card_id)
        file_path = os.getcwd() + '/resources/json/b360_Jsons/buildcard_put_promo.json'

        # Read the JSON file
        with open(file_path, 'r') as json_file:
            data = json.load(json_file)

        # Update the build_card_id field
        data['pricing_params']['build_card_id'] = build_card_id

        # Write the updated data back to the JSON file
        with open(file_path, 'w') as json_file:
            json.dump(data, json_file, indent=4)

        # Create JSON payload
        payload = json.dumps(data)
        print(payload)

        # payload = json.dumps({
        # "promotion_id": 634,
        # "pricing_params": {
        #     "currency": {
        #     "multiplier": 0.6,
        #     "exchange_rate": 83.323853,
        #     "code": "INR",
        #     "custom_prototype_price": 21185.5932203389
        #     },
        #     "team": {
        #     "id": 3,
        #     "price_multiplier": 1,
        #     "week_multiplier": 1
        #     },
        #     "build_card_phases": {
        #     "design": {
        #         "platform_ids": [
        #         1
        #         ],
        #         "speed": {
        #         "id": 4,
        #         "price_multiplier": 0.75,
        #         "week_multiplier": 1.25
        #         },
        #         "id": 2
        #     },
        #     "full_build": {
        #         "platform_ids": [
        #         1
        #         ],
        #         "speed": {
        #         "id": 4,
        #         "price_multiplier": 0.75,
        #         "week_multiplier": 1.25
        #         },
        #         "id": 5
        #     }
        #     },
        #     "partner_multiplier": 1,
        #     "application_ids": [
        #     978
        #     ],
        #     "relaxed_speed": {
        #     "id": 4,
        #     "price_multiplier": 0.75,
        #     "week_multiplier": 1.25
        #     },
        #     "duration_multiplier": 0.75,
        #     "price_multiplier": 2.14,
        #     "custom_price_multiplier": 0.63,
        #     "features": [
        #     {
        #         "id": 2667,
        #         "feature_set_id": 1,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Splash Screen"
        #     },
        #     {
        #         "id": 2606,
        #         "feature_set_id": 1,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Signup/Login Module"
        #     },
        #     {
        #         "id": 2786,
        #         "feature_set_id": 1,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Terms And Conditions"
        #     },
        #     {
        #         "id": 2967,
        #         "feature_set_id": 1,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Two-Factor Authentication"
        #     },
        #     {
        #         "id": 1109,
        #         "feature_set_id": 1,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Facebook Login MP"
        #     },
        #     {
        #         "id": 875,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Customisable User Profiles"
        #     },
        #     {
        #         "id": 10642,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Account Creation"
        #     },
        #     {
        #         "id": 2446,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": 2,
        #         "title": "Roles And Permissions"
        #     },
        #     {
        #         "id": 2584,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Settings"
        #     },
        #     {
        #         "id": 2413,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Request Management"
        #     },
        #     {
        #         "id": 455,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Block Users"
        #     },
        #     {
        #         "id": 2182,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Privacy Settings"
        #     },
        #     {
        #         "id": 2893,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Ticket System"
        #     },
        #     {
        #         "id": 157,
        #         "feature_set_id": 2,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Admin Console"
        #     },
        #     {
        #         "id": 697,
        #         "feature_set_id": 3,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Content Management"
        #     },
        #     {
        #         "id": 1451,
        #         "feature_set_id": 3,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "In-App Purchasing"
        #     },
        #     {
        #         "id": 138,
        #         "feature_set_id": 3,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Ad Manager"
        #     },
        #     {
        #         "id": 1608,
        #         "feature_set_id": 3,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Library"
        #     },
        #     {
        #         "id": 2096,
        #         "feature_set_id": 3,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Photo Library"
        #     },
        #     {
        #         "id": 1043,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Elastic Search"
        #     },
        #     {
        #         "id": 2547,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Search"
        #     },
        #     {
        #         "id": 1143,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Favourites"
        #     },
        #     {
        #         "id": 475,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Bookmark"
        #     },
        #     {
        #         "id": 2200,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Product Quickview"
        #     },
        #     {
        #         "id": 322,
        #         "feature_set_id": 16,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Audit Trail"
        #     },
        #     {
        #         "id": 1352,
        #         "feature_set_id": 16,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Graphical Charts"
        #     },
        #     {
        #         "id": 193,
        #         "feature_set_id": 16,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Usage Insights"
        #     },
        #     {
        #         "id": 2573,
        #         "feature_set_id": 16,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Sentiment Analysis"
        #     },
        #     {
        #         "id": 1369,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Hamburger Menu"
        #     },
        #     {
        #         "id": 1876,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Navigation Menu"
        #     },
        #     {
        #         "id": 1178,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Filter Items"
        #     },
        #     {
        #         "id": 194,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Advanced Search"
        #     },
        #     {
        #         "id": 583,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Categories/Sub Categories"
        #     },
        #     {
        #         "id": 581,
        #         "feature_set_id": 4,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Catalogue"
        #     },
        #     {
        #         "id": 2943,
        #         "feature_set_id": 5,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Trending"
        #     },
        #     {
        #         "id": 1141,
        #         "feature_set_id": 5,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Recommendation Engine"
        #     },
        #     {
        #         "id": 133,
        #         "feature_set_id": 6,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Activity Feed"
        #     },
        #     {
        #         "id": 2962,
        #         "feature_set_id": 6,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Twilio Integration"
        #     },
        #     {
        #         "id": 305,
        #         "feature_set_id": 6,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Audio Call"
        #     },
        #     {
        #         "id": 2585,
        #         "feature_set_id": 11,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Share"
        #     },
        #     {
        #         "id": 134,
        #         "feature_set_id": 16,
        #         "user_requested": False,
        #         "feature_count": None,
        #         "title": "Activity Log"
        #     }
        #     ],
        #     "promotion": {
        #     "id": 634,
        #     "code": "5per100",
        #     "discount": 5000,
        #     "weeks_discount": None,
        #     "banner_message": None,
        #     "error_message": "test",
        #     "multiplier": 0,
        #     "discount_percentage": 5,
        #     "type": "PercentageDiscountPromotion",
        #     "generic_promotion": False,
        #     "discounted_feature_count": 0,
        #     "banner": None,
        #     "discount_on_count": False,
        #     "discounted_platform_count": 0,
        #     "expires_at": "2024-05-02",
        #     "enabled": True,
        #     "used": True,
        #     "promotion_type": "nil",
        #     "countries": [],
        #     "weeks_discount_percentage": 5,
        #     "deposit": None,
        #     "months_discount": None,
        #     "upfront_discount_percentage": 0,
        #     "description": "test",
        #     "is_enterprise_promo": False,
        #     "company_size": [],
        #     "role_in_company": [],
        #     "months_extension_max": None,
        #     "weeks_extension_max": None,
        #     "success_banner": None,
        #     "currency_codes": [],
        #     "speed": [],
        #     "team": [],
        #     "applications": [],
        #     "features": [],
        #     "platforms": []
        #     },
        #     "version": 3,
        #     "feature_breakup_needed": True,
        #     "subscription_flow": True,
        #     "new_care_flow": True,
        #     "care_type": None,
        #     "build_card_id": build_card_id
        # }
        # })
        headers = {
        'accept': 'application/json, text/plain, */*',
        'accept-language': 'en-GB,en-US;q=0.9,en;q=0.8',
        'authtoken': auth_token,
        'content-type': 'application/json',
        'origin': 'https://staging.builder.ai',
        'referer': 'https://staging.builder.ai/',
        'sec-ch-ua': '"Google Chrome";v="123", "Not:A-Brand";v="8", "Chromium";v="123"',
        'sec-ch-ua-mobile': '?0',
        'sec-ch-ua-platform': '"macOS"',
        'sec-fetch-dest': 'empty',
        'sec-fetch-mode': 'cors',
        'sec-fetch-site': 'same-site',
        'user-agent': 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36',
        'Cookie': '_engineerai_session=V3JMc1p4UGI0Vm4yUVd2aTFKemZxbUlxUDQzbUc0U3JEaVNEcXEzNHJZVWxvRFVtMGhpMmZHUTA1STNBSDkzUHE2SmhwdWxwMVZ3WElaaWF4WkFmdXc9PS0tQ2RuS1FmMzVEZjJBZmdFSEYvbk5aQT09--01c346e3921c5e15915ac724d68dd4cbcbba6d58; _session_id=UUFoQ0NVaGpVRW9LN3daaVNKS0hDK3J3djJWSGZ1RmxFSjZlNnI2dmNHYXRpTzRkOUtySXVXSGIxNFZ3VEZQc2JHQy9jWHZadE13UVZhajk3ampObmc9PS0tSmZJblYrS01oN0ptTEtUdjEva0pIQT09--5d3272dbd6ad472b37bdcce8c13efffdc3a994e0'
        }

        response = requests.request("PUT", url, headers=headers, data=payload)

        print(response.text)

    @keyword
    def parse_to_dict(self,data):
        # data = json.loads(resp_js)

        # Creating a dictionary with alias names as keys and their corresponding IDs as values
        alias_id_dict = {entry["alias_name"]: entry["id"] for entry in data["card_completed_build_card"]}

        print(alias_id_dict)
        return alias_id_dict

    @keyword
    def get_random_dict_item(self, dictionary):
        key = random.choice(list(dictionary.keys()))
        return key, dictionary[key]

    @keyword
    def get_keys_by_value(self,dict,value):
        for key,val in dict.items():
            if val==value:
                return key
        return None
    
    @keyword
    def extract_numbers_from_string(self,string):
        result = re.sub(r'\D', '', string)
        return int(result)

    @keyword
    def is_lambda_test(self, tags):
        if "lambdatest" in tags:
            return True
        else:
            return False

    @keyword
    def decode_base64_text(self, encoded_text):
        # Decode the Base64 encoded text
        decoded_bytes = base64.b64decode(encoded_text)
        # Convert the bytes to a string
        decoded_text = decoded_bytes.decode('utf-8')
        return decoded_text
    
    @keyword
    def generate_random_password(self, length=10):
        if length < 10:
            raise ValueError("Password length should be 10 or more characters.")
    
        # Define character sets
        numbers = string.digits
        cap_letters = string.ascii_uppercase
        small_letters = string.ascii_lowercase
        special_chars = string.punctuation
    
        # Make sure we include at least 2 characters from each category
        password = [
            random.choice(numbers) for _ in range(2)] + \
            [random.choice(cap_letters) for _ in range(2)] + \
            [random.choice(small_letters) for _ in range(2)] + \
            [random.choice(special_chars) for _ in range(2)]
    
        # Fill the rest of the password length with a random choice of all character sets
        all_chars = numbers + cap_letters + small_letters + special_chars
        password += [random.choice(all_chars) for _ in range(length - len(password))]
    
        # Shuffle the resulting list to make the password more random and unpredictable
        random.shuffle(password)
    
        # Join the list into a string and return it
        return ''.join(password)

    @keyword
    def get_random_build_card_name(cls,prefix='test99auto_bsalesforce_'):
        faker_instance = Faker()
        random_word = faker_instance.password(length=8, special_chars=False, digits=True, upper_case=True, lower_case=True)
        return prefix + random_word
        
    def __init__(self):
        self.fake = Faker('en_IN')  # initialize faker once

    @keyword("Generate Prefixed Full Name")
    def generate_prefixed_full_name(self):
        while True:
            first = self.fake.first_name()
            last = self.fake.last_name()
            if len(first) == 5 and len(last) == 5:
                return f"Test{first} {last}"

    @keyword("Generate Random Mobile Number")
    def generate_random_mobile_number(self):
        """Generates a valid random Indian mobile number in +91-9XXXXXXXXX format."""
        start_digit = '9'
        remaining_digits = ''.join(random.choices('0123456789', k=9))
        return f"+91-{start_digit}{remaining_digits}"
