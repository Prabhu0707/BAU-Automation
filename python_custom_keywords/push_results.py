import requests
import os
from datetime import datetime
from robot.api import ExecutionResult, ResultVisitor
from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn

class push_results:

    @keyword
    def push_results_to_testrail_dashboard(self, output_xml_path=r"C:\Repo\BAU-automation-project1\output.xml"):
        if not os.path.exists(output_xml_path):
            print(f"❌ '{output_xml_path}' does not exist.")
            return

        try:
            result = ExecutionResult(output_xml_path)
            result.configure(statistics=True, suite_stat_level='SUITE')
            result.visit(ResultVisitor())
            print(f"✅ Total tests found: {len(result.suite.tests)}")
            for test in result.suite.tests:
                print(f"🧪 {test.name} | Status: {test.status} | Tags: {test.tags}")

        except Exception as e:
            BuiltIn().log(f"❌ output.xml not readable: {e}", level="WARN")
            print(f"❌ XML parsing error: {e}")
            return

        # ✅ Define these here or load from env/config
        TESTRAIL_URL = "https://tyagijiiii.testrail.io"
        USERNAME = "shubhamtyagi@wattmonk.com"
        API_KEY = "6Jph5hmJeeHm0E8Zed98-M97PszFnJqtpuNhZ/Kf3"
        PROJECT_ID = 1
        SUITE_ID = 1
        RUN_ID = None

        test_results = []
        for test in result.suite.tests:
            for tag in test.tags:
                if tag.upper().startswith("C"):
                    try:
                        case_id = int(tag[1:])
                        status_id = 1 if test.status == "PASS" else 5
                        test_results.append({
                            "case_id": case_id,
                            "status_id": status_id,
                            "comment": f"{test.name} Status: {test.status}"
                        })
                    except ValueError:
                        print(f"⚠️ wrong tag id: {tag}")

        if not test_results:
            print("⚠️ No test results with valid C-tags found.")
            return

        auth = (USERNAME, API_KEY)
        headers = {"Content-Type": "application/json"}

        if RUN_ID is None:
            current_time = datetime.now().strftime("%Y-%m-%d %H:%M")
            run_data = {
                "suite_id": SUITE_ID,
                "name": f"Wattmonk Automation Results - {current_time}",
                "include_all": True
            }

            response = requests.post(
                f"{TESTRAIL_URL}/index.php?/api/v2/add_run/{PROJECT_ID}",
                json=run_data,
                auth=auth,
                headers=headers
            )

            if response.status_code != 200:
                print(f"❌ Failed to create TestRail run: {response.text}")
                return

        # 🔄 Push results here if needed (future logic)
        print("✅ Results ready to be pushed to TestRail.")
