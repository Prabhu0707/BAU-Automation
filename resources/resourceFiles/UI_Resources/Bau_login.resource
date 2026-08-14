*** Settings ***
Resource    base.resource


*** Variables ***
# ${URL}    https://speed.wattmonk.com/sign-in
${EMAIL}                        shubhamtyagi@wattmonk.com
${PASSWORD}                     Babu@14101993
# locators
${BAU_EMAIL_FILED}              //input[@id="input_email"]
${BAU_PASSWORD_FIELD}           //input[@id="password"]
${LOGIN_BUTTON}                 //span[text()=" Sign in "]
${Home_TAB}                     //p[text()="Dashboard"]
${USERADMIN_PROFILE_BUTTON}     //span//img[@src="https://wattmonk.s3.ap-south-1.amazonaws.com/473/logo/wattmionklogo_1734409269070.png"]
${USER_PROFILE_BUTTON}          //button[@id="profile"]
${USERPROFILE_LOGOUT_BUTTON}    //span[text()="Sign out"]
${CLOSED_DEMO_POPOPLOC}         //span//i[@id="close"]
${SKIP_LOCATOR}                 //button[text()="Skip"]
${False}                        False
${True}                         True


*** Keywords ***
Login Into wattmonk Via UI
    [Arguments]    ${email}    ${password}
    Set Text On Element Via UI    text=${email}    locator=${BAU_EMAIL_FILED}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Set Text On Element Via UI    text=${password}    locator=${BAU_PASSWORD_FIELD}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Click On Element Via UI    ${LOGIN_BUTTON}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible

# Hover Mouse On Billing
    # [Tags]    robot:private
    # Mouse Over    ${BILLING_LOC}
    # Sleep    0.5s

User opens the wattmonk url
    ${base_url}=    Get Environment Variable    WATTMONK.BASEURL
    Launch Browser    ${base_url}    ${CHROME}

User enter the email and password
    [Arguments]    ${email}    ${password}
    Set Text On Element Via UI    text=${email}    locator=${BAU_EMAIL_FILED}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Set Text On Element Via UI    text=${password}    locator=${BAU_PASSWORD_FIELD}    wait_timeout=${WAIT_TIMEOUT_MIN}

Click on sign in button
    Click On Element Via UI    ${LOGIN_BUTTON}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Override Geolocation    28.6139    77.2090

Verify users should be signed in wattmonk successfully
    [Arguments]    ${Signin_verification}=${False}
    IF    '${Signin_verification}' == '${True}'
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE
        Click On Element Via UI    ${SKIP_LOCATOR}    wait_timeout=${WAIT_TIMEOUT_MIN}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    END

Handle Expired Password Popup
    [Documentation]    Closes 'Your password has expired' popup if present
    ${popup_visible}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible
    ...    xpath=//div[contains(text(),'Your password has expired')]
    ...    timeout=5s
    IF    ${popup_visible}
        Click Element    xpath=//button[contains(text(),'Remind me later') or contains(text(),'×')]
    END
    IF    ${popup_visible}    Log    Password popup handled successfully
    Run Keyword Unless    ${popup_visible}    Log    No password popup found

User enter incorrect email and password
    [Arguments]    ${email}    ${password}
    Set Text On Element Via UI    text=${email}    locator=${BAU_EMAIL_FILED}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Set Text On Element Via UI    text=${password}    locator=${BAU_PASSWORD_FIELD}    wait_timeout=${WAIT_TIMEOUT_MIN}

Verify users should not be signed in wattmonk
    ${url}=    Get Location
    ${url}=    Evaluate    "${url}".split('?')[0]
    ${base_url}=    Get Environment Variable    WATTMONK.BASEURL
    ${base_url}=    Evaluate    "${base_url}".rstrip('/')
    ${expected_url}=    Set Variable    ${base_url}/sign-in
    Click On Element Via UI    ${LOGIN_BUTTON}    wait_timeout=${WAIT_TIMEOUT_MIN}
    Should Be Equal As Strings    ${url}    ${expected_url}    email and password is incorrect

Login With Google Simple
    ${base_url}=    Get Environment Variable    WATTMONK.BASEURL
    Open Browser    ${base_url}    ${CHROME}
    Maximize Browser Window
    Click Element    xpath=${LOGIN_XPATH}
    Sleep    3s
    ${main}=    Get Window Handle
    ${handles}=    Get Window Handles

    FOR    ${h}    IN    @{handles}
        IF    '${h}' != '${main}'    Switch Window    ${h}
    END

    Wait Until Element Is Visible    xpath=//input[@type='email']    timeout=10s
    Input Text    xpath=//input[@type='email']    ${EMAIL}
    Click Element    xpath=//span[text()='Next']
    Sleep    2s

    Wait Until Element Is Visible    xpath=//input[@type='password']    timeout=10s
    Input Text    xpath=//input[@type='password']    ${PASSWORD}
    Click Element    xpath=//span[text()='Next']
    Sleep    3s
    Switch Window    ${main}
    Wait Until Element Is Visible    ${Home_TAB}    timeout=15s
