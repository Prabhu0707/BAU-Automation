*** Settings ***
Resource    ../../../resources/resourceFiles/global.resource
*** Variables ***
${WAIT_TIMEOUT_SHORT}    5 seconds
${WAIT_TIMEOUT_2S}    5 seconds
${WAIT_TIMEOUT_MICRO}    5 seconds
${WAIT_TIMEOUT_MIN}    10 seconds
${WAIT_TIMEOUT_NORMAL}    15 seconds
${WAIT_TIMEOUT_LONG}    30 seconds
${CHROME}    chrome
${EDGE}      edge
${WM.PREPAID.CL.SADMIN}    speedtestcsa@gmail.com
${WM.PREPAID.CL.SPSW}    test321
${IS_CI}     ${False}    # Local में False, GitHub पे True



*** Keywords ***
*** Keywords ***
Launch Browser
    [Arguments]    ${url}    ${browser}
    ${chrome_options}=    Evaluate    selenium.webdriver.ChromeOptions()    selenium
    ${is_ci}=    Get Environment Variable    IS_CI    False

    ${args}=    Create List
    ...    --guest
    ...    --disable-blink-features=AutomationControlled
    ...    --disable-features=IsolateOrigins,site-per-process
    ...    --disable-infobars
    ...    --no-sandbox
    ...    --disable-dev-shm-usage
    ...    --disable-gpu
    ...    --remote-allow-origins=*

    IF    '${is_ci}' == 'True'
        Append To List    ${args}    --headless=new
        Append To List    ${args}    --window-size=1920,1080
    ELSE
        Append To List    ${args}    --start-maximized
        Append To List    ${args}    --window-position=0,0
        Append To List    ${args}    --force-device-scale-factor=1
        Append To List    ${args}    --high-dpi-support=1
    END

    # unique profile (cross-platform temp dir)
    ${timestamp}=    Get Time    epoch
    ${random}=       Generate Random String    5
    ${tmp}=          Evaluate    __import__('tempfile').gettempdir()
    ${user_data_arg}=    Set Variable    --user-data-dir=${tmp}${/}chrome-${timestamp}-${random}
    Append To List    ${args}    ${user_data_arg}

    FOR    ${arg}    IN    @{args}
        Call Method    ${chrome_options}    add_argument    ${arg}
    END
    ${exclude_switches}=    Create List    enable-automation    enable-logging
    Call Method    ${chrome_options}    add_experimental_option    excludeSwitches    ${exclude_switches}
    Call Method    ${chrome_options}    add_experimental_option    useAutomationExtension    ${False}
    Call Method    ${chrome_options}    set_capability    pageLoadStrategy    eager

    # Open to about:blank first → set size immediately → then navigate
    Open Browser    about:blank    ${browser}    options=${chrome_options}
    Set Window Position    0    0
    Set Window Size        1920    1080
    Go To    ${url}

    IF    '${is_ci}' == 'False'
        Maximize Browser Window
    END
    Delete All Cookies


 
Logout From wattmonk Via UI successfully
    [Arguments]    ${User}    ${Logout_Required}=${NONE}    ${logout_done}=${False}
    ${url}=    Get Location
    ${base_url}=    Get Environment Variable    WATTMONK.BASEURL
    ${base_url}=      Evaluate    "${base_url}".rstrip('/')   
    ${expected_url}=    Set Variable    ${base_url}/home/dashboard/overview
    Sleep    1s
   
    IF    '${logout_done}'== '${True}'
    Click On Element Via UI    ${USERPROFILE_LOGOUT_BUTTON}    wait_timeout=${WAIT_TIMEOUT_MIN}
        Click On Element Via UI   ${USERPROFILE_LOGOUT_BUTTON}   wait_timeout=${WAIT_TIMEOUT_MIN}
    END
    ${url}=    Replace String    ${url}    //home    /home
    Should Be Equal As Strings    ${url}    ${expected_url}

Click On Element Via UI
    [Arguments]    ${locator}    ${element_name}=${None}    ${using_js}=${False}    ${wait_until_visible}=${True}
    ...    ${wait_timeout}=${WAIT_TIMEOUT_NORMAL}    &{kwargs}
    IF    not $element_name
        ${element_name}=    Set Variable    ${locator}
    END
    IF    ${wait_until_visible}
        Run Keyword And Return Status    Wait Until Element Is Visible    ${locator}    ${wait_timeout}    ${element_name} is not visible
    END
    IF    $using_js
        ${element}=    Get WebElement    ${locator}
        Execute Javascript    arguments[0].click();    ARGUMENTS    ${element}
    ELSE
        Click Element    ${locator}        
    END
    Sleep    ${WAIT_TIMEOUT_SHORT}    Clicked On ${element_name}

Set Text On Element Via UI
    [Arguments]    ${text}    ${locator}    ${element_name}=${None}    ${wait_timeout}=${WAIT_TIMEOUT_NORMAL}
    ...    ${click_on_element}=${True}    ${clear_text}=${True}    &{kwargs}
    IF    not $element_name
        ${element_name}=    Set Variable    ${locator}
    END
    IF    ${click_on_element}
        Click On Element Via UI    ${locator}    ${element_name}    wait_timeout=${wait_timeout}    &{kwargs}
    END
    Input Text    ${locator}    ${text}    clear=${clear_text}
    Sleep    ${WAIT_TIMEOUT_SHORT}    Entered ${text} On ${element_name}

Scroll To Element
    [Arguments]    ${locator}    ${by_js}=${False}    ${wait_until_visible}=${True}    &{kwargs}
    Wait Until Page Contains Element    ${locator}
    ${webelemet}=    Get WebElement    ${locator}
    IF    ${by_js}
        Execute Javascript    arguments[0].scrollIntoView({block: 'center', inline: 'nearest'});    ARGUMENTS    ${webelemet}
    ELSE
        Scroll Element Into View    ${locator}
    END
    IF    $wait_until_visible
        Wait For Element To Become Visible    ${locator}    Not able to scroll to ${locator}
    END

Wait For Element To Become Visible
    [Arguments]    ${locator}    ${msg}=${None}    ${wait_timeout}=${WAIT_TIMEOUT_NORMAL}
    Wait Until Element Is Visible    ${locator}    ${wait_timeout}
    ${is_visible}=    Run Keyword And Return Status    SeleniumLibrary.Wait Until Element Is Visible    ${locator}
    ...    ${WAIT_TIMEOUT_NORMAL}    ${msg}
    RETURN    ${is_visible}

Wait For SF Spinner Loader To Become Invisible
    [Arguments]    ${timeout}=60s
    Sleep    1s
    ${wait}=    Subtract Time From Time    ${timeout}    3s
    Wait Until Page Does Not Contain Element
    ...    ${SF_SPINNER_LOADER}
    ...    ${wait}
    ...    SF Spinner Loader does not disappear in ${timeout}
    Sleep    2s

Verify Toast Message
    [Arguments]    ${text}    ${wait_timeout}=${WAIT_TIMEOUT_LONG}
    Format Locator And Wait Until Visible    ${TOAST_LOCATOR}    ${text}    wait_timeout=${wait_timeout}


Format Locator And Wait Until Visible
    [Arguments]    ${locator}    @{strings}    ${wait_timeout}=${WAIT_TIMEOUT_NORMAL}
    ${locator}=    Format Locator    ${locator}    @{strings}
    Wait For Element To Become Visible    ${locator}    ${locator} is not visible    ${wait_timeout}
    RETURN    ${locator}

Format Locator
    [Arguments]    ${locator}    @{args}
    ${locator}=    Format String    ${locator}    @{args}
    RETURN    ${locator}

Get Text Of Element
    [Arguments]
    ...    ${locator}
    ...    ${element_name}=${None}
    ...    ${wait_for_visible}=${False}
    ...    ${by_js}=${False}
    ...    &{kwargs}
    IF    not $element_name
        ${element_name}=    Set Variable    ${locator}
    END
    IF    $wait_for_visible
        Element Should Be Visible    ${locator}    "${element_name}" is Not Visible
    END
    IF    $by_js
        ${text}=    SeleniumLibrary.Get Element Attribute    ${locator}    value
    ELSE
        ${text}=    Get Text    ${locator}
    END
    RETURN    ${text}

Format Locator And Get Text
    [Arguments]
    ...    ${locator}
    ...    @{strings}
    ...    ${by_js}=${False}
    ...    ${wait_for_visible}=${True}
    ...    ${wait_timeout}=${WAIT_TIMEOUT_MIN}
    ${locator}=    Format Locator    ${locator}    @{strings}
    IF    $wait_for_visible
        Wait For Element To Become Visible    ${locator}    wait_timeout=${wait_timeout}
    END
    IF    ${by_js}
        ${text}=    SeleniumLibrary.Get Element Attribute    ${locator}    value
    ELSE
        ${text}=    Get Text Of Element    ${locator}
    END
    RETURN    ${text}

Verify Checkbox Selection
    [Arguments]    ${element}    ${len}=0    ${is_selected}=${True}
    ${checkbox_selected}=    Execute JavaScript    return document.querySelectorAll('${element}')[${len}].checked
    Should Be Equal    ${checkbox_selected}    ${is_selected}
    RETURN    ${checkbox_selected}

Open New Tab With URL
    [Arguments]    ${url}
    [Documentation]    Opens a new tab with the specified URL.
    Execute Javascript    window.open("${url}","_blank");

Switch To Window Based On Index
    [Arguments]    ${index}
    ${handles}=    Get Window Handles
    Switch Window    ${handles}[${index}]

Get Text Of All The Elements
    [Documentation]    Returns The Text In list format for all the matching nodes
    [Arguments]    ${locator}    ${wait_timeout}=${WAIT_TIMEOUT_MIN}
    ...    ${wait_for_visible}=${False}    ${strip}=${True}
    ${elements}=    Get List Of All The Elements
    ...    ${locator}    wait_timeout=${wait_timeout}
    ${text}=    Create List
    FOR    ${element}    IN    @{elements}
        ${element_text}=    SeleniumLibrary.Get Element Attribute    ${element}    data-value
        # ${element_text}=    Get Text Of Element    ${element}    wait_for_visible=${wait_for_visible}
        IF    $strip
            Append To List    ${text}    ${element_text.strip()}
        ELSE
            Append To List    ${text}    ${element_text}
        END
    END
    RETURN    ${text}

Get List Of All The Elements
    [Arguments]    ${locator}    ${wait_timeout}=${WAIT_TIMEOUT_MIN}
    ${text}=    Create List
    ${elements}=    Get WebElements    ${locator}
    RETURN    ${elements}

Verify Elements Of List 1 Present On Elements Of List 2
    [Arguments]    ${list1}    ${list2}
    ${list1}=    Evaluate    sorted($list1)
    ${list2}=    Evaluate    sorted($list2)
    FOR    ${element}    IN    @{list1}
        List Should Contain Value    ${list1}    ${element}
    END
The user opens the wattmonk URL
    [Arguments]    ${email}    ${password}    
    ${base_url}=    Get Environment Variable    WATTMONK.BASEURL
    Launch Browser    ${base_url}    ${CHROME}
    Wait Until Keyword Succeeds    20x    5s    Wait Until Element Is Visible   ${BAU_EMAIL_FILED}    2s
    Wait Until Keyword Succeeds    25x    1s    Click Element    ${BAU_EMAIL_FILED}
    #Wait Until Keyword Succeeds    10s    1x    
    Input Text    ${BAU_EMAIL_FILED}    ${email}  
    Wait Until Keyword Succeeds    25x    2s    Wait Until Element Is Visible     ${BAU_PASSWORD_FIELD}    5s 
    Wait Until Keyword Succeeds    25x    1s    Click Element     ${BAU_PASSWORD_FIELD}      
    Wait Until Keyword Succeeds    25x    1s    Input Password    ${BAU_PASSWORD_FIELD}    ${password}        
    Wait Until Keyword Succeeds    25x    1s    Click Element    ${LOGIN_BUTTON}
   

*** Keywords ***
#Push Result To Testrail
    #${tags}=      Get Tags
   # ${case_id}=   Set Variable    ${tags[0]}
    
   # ${status}=    Set Variable If    '${TEST STATUS}' == 'PASS'    1    5
   # ${message}=   Get Variable Value    ${TEST MESSAGE}    No failure reason
    #${comment}=   Set Variable If    '${TEST STATUS}' == 'PASS'    Test Passed ✅    Failed ❌: ${message}
    
   # ${helper}=    Evaluate    __import__('testrail_helper').TestRailAPIClient('1','1')
   # ${result}=    Call Method    ${helper}    add_result_for_case    ${case_id}    ${status}    ${comment}
   # Log    ✔ Test result pushed to TestRail: ${result}
