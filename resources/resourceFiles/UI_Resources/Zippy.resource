*** Settings ***
Resource    base.resource


*** Variables ***
# Strings
# ${ADMIN}                                    admin
# ${LOGIN}                                    login
# ${BUILD}                                    build

# locators
${SETUP_PAGE_SEARCH_LOC}                    //input[@title="Search Setup"]
${SELECT_USER_FROM_SEARCHED_LIST}           //div[@class="listContent"]//ul//li[@role="presentation"]//a[@role="option"]//div//span[contains(@title,"{}")]
${SETUP_USER_LOGIN_BUTTON}                  //div[@class="pbHeader"]//td[@class="pbButton"]//input[@name="login"]
${IFRAME_XPATH}                            //iframe[contains(@name,'vfFrameId')]

*** Keywords ***
# Click On Leads Tab
#     Wait Until Element Is Visible    ${LEADS_TAB_LOC}    timeout=30s
#     Click On Element Via UI    ${LEADS_TAB_LOC}    using_js=${True}    wait_timeout=${WAIT_TIMEOUT_NORMAL}
#     Wait Until Element Is Visible
#     ...    ${LEADS_NEW_BUTTON_LOC}
#     ...    timeout=${WAIT_TIMEOUT_NORMAL}
#     ...    error=${LEADS_NEW_BUTTON_LOC}is not visible

Search User In Setup Search
    [Arguments]    ${user_search_value}
    Wait Until Element Is Visible    ${SETUP_PAGE_SEARCH_LOC}    timeout=10s
    Set Text On Element Via UI    text=${user_search_value}    locator=${SETUP_PAGE_SEARCH_LOC}    wait_timeout=${WAIT_TIMEOUT_LONG}
    Sleep    2s
    ${locator}=    Format String    ${SELECT_USER_FROM_SEARCHED_LIST}    ${user_search_value}
    Wait Until Element Is Visible    ${locator}    timeout=10s
    Click On Element Via UI    ${locator}    using_js=${True}    wait_timeout=${WAIT_TIMEOUT_NORMAL}
    Wait For SF Spinner Loader To Become Invisible    ${WAIT_TIMEOUT_LONG}
    Sleep    4s

Click On Login Button At User Profile Page

    Wait Until Element Is Visible    ${IFRAME_XPATH}
    Select Frame    xpath=${IFRAME_XPATH}
    Wait Until Element Is Visible    ${SETUP_USER_LOGIN_BUTTON}    timeout=10s
    Click On Element Via UI    ${SETUP_USER_LOGIN_BUTTON}    using_js=${True}    wait_timeout=${WAIT_TIMEOUT_NORMAL}
    Unselect Frame
    



