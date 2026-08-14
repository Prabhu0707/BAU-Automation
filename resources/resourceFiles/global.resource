*** Settings ***
Resource          common_resources/assertions.resource
Resource          common_resources/resource_base.resource
Resource          ../resourceFiles/UI_Resources/base.resource
Resource         ../resourceFiles/UI_Resources/Bau_login.resource
Resource         ../resourceFiles/UI_Resources/Permitting.resource
Resource         ../resourceFiles/UI_Resources/Plan_set.resource
Resource         ../resourceFiles/UI_Resources/prelim.resource
Resource         ../resourceFiles/UI_Resources/Pto.resource
Resource         ../resourceFiles/UI_Resources/survey.resource
Resource         ../resourceFiles/UI_Resources/Zippy.resource
Library          ../../python_custom_keywords/test_utils.py
#Library          ../../python_custom_keywords/testrail_helper.py
Library           ../../python_custom_keywords/mock_location.py
Library           ../../python_custom_keywords/push_results.py
#Library           ../../python_custom_keywords/send_email.py
Library          ../../python_custom_keywords/slack_notify.py    WITH NAME    Slack



Library    RequestsLibrary
Library    FakerLibrary
Library    JSONLibrary
Library    String
Library    Collections
Library    XML
Library    DateTime
Library    OperatingSystem
Library    Process
# Library    lxml.html        # ❌ remove this
Library    SeleniumLibrary
Library    BuiltIn
# Library    SeleniumLibraryExtensions





