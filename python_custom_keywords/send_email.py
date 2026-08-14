from robot.api.deco import keyword
from robot.api import ExecutionResult
import smtplib
import os
from datetime import datetime
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart
from email.utils import formataddr

class SendEmail:

    @keyword("Send Daily Automation Email")
    def send_daily_automation_email(self):
        # 📅 Current date
        today = datetime.now().strftime("%d-%B-%Y")

        # 🔒 Sender Info
        sender_email = os.getenv("SENDER", "shubhamtyagi@wattmonk.com")
        sender_name = os.getenv("SENDER_NAME", "Shubham Tyagi - Automation Bot")
        app_password = os.getenv("PASSWORD", None)

        if not app_password:
            print("❌ EMAIL password not set in env.")
            return

        # 📥 Receiver Emails
        receivers_str = os.getenv("RECEIVERS", "")
        if not receivers_str.strip():
            receivers = [
                "shubhamtyagi@wattmonk.com",
                "rrout@wattmonk.com",
                "ashishrana@wattmonk.com",
                "prabhat@wattmonk.com",
                "mahesh@wattmonk.com",
                "paurush@wattmonk.com"
            ]
        else:
            receivers = [email.strip() for email in receivers_str.split(",") if email.strip()]

        # 🔗 GitHub Report Link
        report_url = os.getenv(
            "GITHUB_REPO_URL",
            "https://github.com/wattmonk-qa/BAU-automation-project1/blob/master/report/report.html"
        )

        # 📊 Parse test stats from Robot's output.xml
        try:
            result = ExecutionResult('output.xml')
            result.configure(stat_config={'suite_stat_level': 2})
            result.suite.statistics  # trigger parsing

            total = result.suite.stat.total
            passed = result.suite.stat.passed
            failed = result.suite.stat.failed
        except Exception as e:
            print(f"❌ Error parsing output.xml: {e}")
            total, passed, failed = "N/A", "N/A", "N/A"

        # 📩 Email subject & content
        subject = f"BAU Automation Report - {today}"
        html_content = f"""
        <p>Hello Team,</p>
        <p>Please find the <strong>Daily Automation Report</strong> for <strong>{today}</strong>:</p>

        <ul>
            <li><strong>Total Test Cases:</strong> {total}</li>
            <li><strong>✅ Passed:</strong> {passed}</li>
            <li><strong>❌ Failed:</strong> {failed}</li>
        </ul>

        <p>🔗 <a href="{report_url}">Click here to view the full HTML Report</a></p>

        <br>
        <p>Regards,<br>Shubham Tyagi</p>
        """

        # ✉️ Compose Email
        msg = MIMEMultipart()
        msg['From'] = formataddr((sender_name, sender_email))
        msg['To'] = ", ".join(receivers)
        msg['Subject'] = subject
        msg.attach(MIMEText(html_content, 'html'))

        # 📤 Send Email
        try:
            with smtplib.SMTP("smtp.gmail.com", 587) as server:
                server.starttls()
                server.login(sender_email, app_password)
                server.sendmail(sender_email, receivers, msg.as_string())
                print("✅ Email sent successfully.")
        except Exception as e:
            print(f"❌ Email sending failed: {e}")
