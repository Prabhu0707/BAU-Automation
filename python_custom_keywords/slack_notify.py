# from datetime import datetime
# import os
# import xml.etree.ElementTree as ET
# import requests

# class SlackNotify:
#     def __init__(self):
#         self.webhook = os.getenv("SLACK_WEBHOOK")
#         if not self.webhook:
#             print("⚠️ SLACK_WEBHOOK not set. Skipping Slack.")

#     def send_slack_report(self, output_xml_path="report/output.xml", include_link=None):
#         date_str = datetime.today().strftime('%d-%B-%Y')
#         title = os.getenv("GITHUB_WORKFLOW", "Wattmonk-Speed-automation-Report")

#         passed = failed = total = 0

#         if os.path.exists(output_xml_path):
#             try:
#                 tree = ET.parse(output_xml_path)
#                 root = tree.getroot()

#                 for stat in root.findall(".//statistics/total/stat"):
#                     stat_text = (stat.text or "").lower()
#                     if "test" in stat_text:
#                         passed = int(stat.attrib.get("pass", 0))
#                         failed = int(stat.attrib.get("fail", 0))
#                         total = passed + failed
#                         break
#             except Exception as e:
#                 print(f"❌ XML error: {e}")

#         # % calculation
#         pass_percent = (passed / total * 100) if total > 0 else 0
#         fail_percent = (failed / total * 100) if total > 0 else 0

#         # 🔥 SIMPLE MESSAGE
#         message = f"*{title} - {date_str}*\n"
#         message += f"\nTotal: `{total}`"
#         message += f"\nPassed: `{passed}`"
#         message += f"\nFailed: `{failed}`"
#         message += f"\nPass %: `{round(pass_percent,2)}%`"
#         message += f"\nFail %: `{round(fail_percent,2)}%`"

#         if include_link:
#             message += f"\n\nReport: {include_link}"

#         self.send(message)

#     def send(self, message):
#         if not self.webhook:
#             return

#         print("🚀 Sending Slack...")
#         response = requests.post(self.webhook, json={"text": message})

#         if response.status_code != 200:
#             print(f"❌ Slack error: {response.text}")
#         else:
#             print("✅ Slack sent")


# if __name__ == "__main__":
#     slack = SlackNotify()
#     slack.send_slack_report(
#         output_xml_path="report/output.xml",
#         include_link=os.getenv("REPORT_LINK")
#     )


from datetime import datetime
import os
import xml.etree.ElementTree as ET
import requests

class SlackNotify:
    def __init__(self):
        self.webhook = os.getenv("SLACK_WEBHOOK")
        if not self.webhook:
            print("⚠️ SLACK_WEBHOOK not set. Skipping Slack.")

    def send_slack_report(self, output_xml_path="report/output.xml", include_link=None, title=None):
        date_str = datetime.today().strftime('%d-%B-%Y')

        # Title priority:
        # 1. Pipeline se passed title
        # 2. SLACK_TITLE env variable
        # 3. GITHUB_WORKFLOW
        # 4. Default title
        title = (
            title
            or os.getenv("SLACK_TITLE")
            or os.getenv("GITHUB_WORKFLOW")
            or "Wattmonk-Speed-automation-Report"
        )

        passed = failed = total = 0

        if os.path.exists(output_xml_path):
            try:
                tree = ET.parse(output_xml_path)
                root = tree.getroot()

                for stat in root.findall(".//statistics/total/stat"):
                    stat_text = (stat.text or "").lower()
                    if "test" in stat_text:
                        passed = int(stat.attrib.get("pass", 0))
                        failed = int(stat.attrib.get("fail", 0))
                        total = passed + failed
                        break
            except Exception as e:
                print(f"❌ XML error: {e}")

        pass_percent = (passed / total * 100) if total > 0 else 0
        fail_percent = (failed / total * 100) if total > 0 else 0

        message = f"*{title} - {date_str}*\n"
        message += f"\nTotal: `{total}`"
        message += f"\nPassed: `{passed}`"
        message += f"\nFailed: `{failed}`"
        message += f"\nPass %: `{round(pass_percent, 2)}%`"
        message += f"\nFail %: `{round(fail_percent, 2)}%`"

        if include_link:
            message += f"\n\nReport: {include_link}"

        self.send(message)

    def send(self, message):
        if not self.webhook:
            return

        print("🚀 Sending Slack...")
        response = requests.post(self.webhook, json={"text": message})

        if response.status_code != 200:
            print(f"❌ Slack error: {response.text}")
        else:
            print("✅ Slack sent")


if __name__ == "__main__":
    slack = SlackNotify()
    slack.send_slack_report(
        output_xml_path="report/output.xml",
        include_link=os.getenv("REPORT_LINK"),
        title=os.getenv("SLACK_TITLE")
    )