*** Settings ***
Library     Dialogs
Resource    ../../../resources/resourceFiles/global.resource

*** Variables ***
${PDF_FILE_PATH}                    ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf
${WMADMIN}                          wattmonkadmin
${PRECL}                            prepaidclient
${POSTCL}                           postpaidclient

# locators
${SURVEY_MODULE}                     //div[@id="survey"]
${SURVEY_FORM}                       //button[@id="survey_add_form"]
${SURVEY_JOB_TYPE_PV}                //button[@id="survey_jobtype_pv-button"]
${SURVEY_JOB_TYPE_BATTERY}           //button[@id="survey_jobtype_battery-button"]
${SURVEY_JOB_TYPE_PV_BATTERY}        //button[@id="survey_jobtype_pvbatttery-button"]
${SURVEY_ADDITIONAL_SERVICES}        //div[@class=“mat-select-arrow-wrapper ng-tns-c74-151”]
${SURVEY_INSTALL_TYPE}               //mat-select[@id="drpdown_addsurvey_form_installtype"]
${SURVEY_INSTALL_TYPE_ROOF}          //span[normalize-space()='House Roof']
${SURVEY_NAME}                       //input[@id="name"]
${SURVEY_EMAIL}                      //input[@id="input_email_survey"]
${SURVEY_PHONE}                      //input[@id="survey_phone"]
${SUVEY_COUNTRY_CODE}                (//mat-select[@id="survey_phone_country"])[2]
${SELECT_INDIA_COUNTRY_CODE}            //*[@class="fi fi-in"]
${SURVEY_ADDRESS}                       //input[@id="input_address"]
${NUMBER_OF_STORIES1}                   (//mat-form-field[.//label[contains(normalize-space(),'No of Stories')]]//mat-select)[1]
${SELECT_NUMBER_OF_STORIES}             //mat-option//span[normalize-space()='3']
${NUMBER_OF_STORIES2}                   (//mat-form-field[.//label[contains(normalize-space(),'No of Stories')]]//mat-select)[2]
${SURVEY_CALENDER}                      //mat-datepicker-toggle[@id="datepicker_calendar"]
${UPLOAD_PROPOSAL_ATTACHMENT1}          //input[@id="undefined"]
${NEXT_MONTH}                           //button[contains(@class,'mat-calendar-next-button')]
${DATE_PICKER}                          xpath=//mat-datepicker-toggle[@id="datepicker_calendar"]
${TODAY_DATE}                           xpath=(//div[contains(@class,'mat-datepicker-content') and not(contains(@style,'display: none'))]//button[@aria-current='date'])[1]
${SURVEY_COMMENTS1}                     //textarea[@id="survey_comments"]
${SCHEDULE_SURVEY_BUTTON}               //button[@id="schedule_survey"]
${PAY_AND_PROCEED_BUTTON}               //button[@id="survey_payandproceed"]
${ASSIGN_SURVEY}                        //button[@id="survey_assign"]
${CONFIRM_PAYMENT_SURVEY}               //button[@id="_itConfirm"]
${ENSITE_ADMIN_EMAIL}                   //input[@id="input_email"]
${ENSITE_ADMIN_PASS}                    //input[@id="password"]
${ENSITE_LOGIN_BUTTON}                  //button[@id="btn_signin_form_submit"]
${ENSITE_LOCAL_SEARCH}                  //input[@placeholder="Search.."]
${ENSITE_LOCAL_ASSIGN}                  //button[@id="btn_listing_survey_new_assign"]
${perf_Type1}                           //span[text()="Assigned by"]
${Survey_name1}                         //tr[contains(@class,'mat-row')][1]//span[contains(text(),'-')]
${RANDOM_SURVEYOY}                      (//td[contains(@class,'cdk-column-Name')]//div)[1]
${Confirm_locyes}	                    //span[normalize-space()='Confirm']
${SURVEY_REQUEST_DETAILS}               //compact-layout[@class='ng-star-inserted']//fuse-loading-bar



*** Keywords ***
User Navigates To The Workorder Module
    [Arguments]    ${Signin_verification}=${PRECL}
    IF    '${Signin_verification}' == 'prepaidclient'
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${CLOSED_DEMO_POPOPLOC}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE IF    "${Signin_verification}" == "postpaidclient"
        Click On Element Via UI    ${SKIP_LOCATOR}    wait_timeout=${WAIT_TIMEOUT_MIN}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE
        # Scroll Element Into View    ${PERMITTING_MODULE}
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${SURVEY_MODULE}
    END
    Wait Until Element Is Visible    ${SURVEY_MODULE}    8s
    Click Element    ${SURVEY_MODULE}
    Sleep    10s

User create a new survey request
    [Arguments]
    ...    ${INDUSTRY}=SOLAR
    ...    ${SERVICE}=SURVEY
    ...    ${COMPANY}=${False}
    ...    ${PAYMENT_CONFIRM}=${False}
    ...    ${DROPCOMP}=PRE
    ...    ${COUNT_STORY}=Story1
    ...    ${STORY}=${True}
    ...    ${use_number_of_story}=${TRUE}

    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SURVEY_FORM}    2s
    Click Element    ${SURVEY_FORM}
    ${Random_email}=    Get Random Email
    ${random_fullname}=    Generate Prefixed Full Name
    Set Test Variable     ${random_fullname}    
    ${random_phone}=    Generate Random Mobile Number

   

    # Fill basic user info
    Input Text    ${SURVEY_EMAIL}     ${Random_email}
    Sleep    2s
    Input Text    ${SURVEY_NAME}    ${random_fullname}
    Sleep    2s
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SUVEY_COUNTRY_CODE}    2s
    Click Element   ${SUVEY_COUNTRY_CODE}
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SELECT_INDIA_COUNTRY_CODE}    2s
    Click Element   ${SELECT_INDIA_COUNTRY_CODE}
    Sleep    2s
    Input Text    ${SURVEY_PHONE}    ${random_phone}


     # Address
    Input Text    ${SURVEY_ADDRESS}    New York    
    Sleep   1s
    Press Keys        ${SURVEY_ADDRESS}    ARROW_DOWN
    Press Keys        ${SURVEY_ADDRESS}    ENTER
    Sleep    2s

    # Number of stories
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${NUMBER_OF_STORIES1}    2s
    Click Element   ${NUMBER_OF_STORIES1}

    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SELECT_NUMBER_OF_STORIES}    2s
    Click Element   ${SELECT_NUMBER_OF_STORIES}

    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${NUMBER_OF_STORIES2}    2s
    Click Element   ${NUMBER_OF_STORIES2}

    Sleep    3s

    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SELECT_NUMBER_OF_STORIES}    2s
    Click Element   ${SELECT_NUMBER_OF_STORIES}


     # Installation type and roof
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SURVEY_INSTALL_TYPE}    2s
    Click Element   ${SURVEY_INSTALL_TYPE}
    Sleep    3s
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${SURVEY_INSTALL_TYPE_ROOF}    2s
    Click Element   ${SURVEY_INSTALL_TYPE_ROOF}



    # Select next enabled date and slot
    Sleep   1s
    Auto Select Next Future Date And Slot
    Sleep   2s
    # Upload file and comments
    Choose File    ${UPLOAD_PROPOSAL_ATTACHMENT1}    ${PDF_FILE_PATH}
    Sleep    2s
    Click Element    ${SURVEY_COMMENTS1}
    Sleep    2s
    Input Text    ${SURVEY_COMMENTS1}    sales proposal file uploaded

    Click Element    ${SCHEDULE_SURVEY_BUTTON}

    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${PAY_AND_PROCEED_BUTTON}    2s
    Click Element   ${PAY_AND_PROCEED_BUTTON}
    Sleep    3s
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${CONFIRM_PAYMENT_SURVEY}    2s
    Click Element   ${CONFIRM_PAYMENT_SURVEY}
    Wait Until Element Is Visible    //div[@id="toast-container"]

    






Auto Select Next Future Date And Slot
    ${today}=    Get Current Date    result_format=%d
    ${today}=    Convert To Integer    ${today}
    Wait Until Keyword Succeeds    25x    1s    Wait Until Element Is Visible    ${DATE_PICKER}    2s
    Wait Until Keyword Succeeds    10x    1s    Click Element    ${DATE_PICKER}
    Wait Until Element Is Visible    ${TODAY_DATE}    10s

    FOR    ${month_try}    IN RANGE    1    13
        Log To Console    Month attempt ${month_try}
        ${date_found}=    Set Variable    False

        FOR    ${date_try}    IN RANGE    1    40
            ${next_date}=    Run Keyword And Ignore Error
            ...    Get WebElement   xpath=(//div[contains(@class,'mat-datepicker-content')and not(contains(@style,'display:none'))]//button[@aria-current='date']/following::button[contains(@class,'mat-calendar-body-cell')and not(@disabled)])[${date_try}]

            ${status}=     Set Variable    ${next_date}[0]
            ${element}=    Set Variable    ${next_date}[1]

            IF    '${status}' == 'FAIL'
                Log To Console    No more enabled dates in this month
                BREAK
            END

            ${date_found}=    Set Variable    True

            Click Element    ${element}
            Sleep    1s

            ${slots_loaded}=    Run Keyword And Return Status
            ...    Wait Until Element Is Visible
            ...    xpath=//button[contains(@id,'slots')]
            ...    8s

            IF    not ${slots_loaded}
                Log To Console    Slots not loaded → trying next date
                CONTINUE
            END

            ${enabled_slots}=    Get Element Count
            ...    xpath=//button[contains(@id,'slots') and not(@disabled)]

            IF    ${enabled_slots} > 0
                Click Element    xpath=(//button[contains(@id,'slots')and not(@disabled)])[1]
                Log To Console    DATE & SLOT SELECTED
                RETURN
            END

            Press Keys    NONE    ESC
            Click Element    ${DATE_PICKER}
            Wait Until Element Is Visible    ${TODAY_DATE}    10s
            Log To Console    Slots disabled → trying next enabled date
        END

        IF    not ${date_found}
            Click Element    ${NEXT_MONTH}
            Wait Until Element Is Visible    ${TODAY_DATE}    10s
            Log To Console    Next month
        END
    END

    Fail    No enabled date & slot found

Click Survey Item
    [Arguments]    ${XPATH}
    [Documentation]    Wait until the element is visible and click it, but do not fail the test if not found
    ${status}=    Run Keyword And Return Status
    ...    Wait Until Keyword Succeeds    15x    2s    Wait Until Element Is Visible    ${XPATH}    2s
    IF    ${status}
        Log    ✅ Element found: ${XPATH} and clicking...
        Run Keyword And Ignore Error    Click Element    ${XPATH}
    ELSE
        Log    ⚠️ Element NOT found: ${XPATH}, skipping click
    END
Optional Yes Click
    ${status}=    Run Keyword And Return Status    Wait Until Element Is Visible    //span[normalize-space()='Yes']    2s
    IF    ${status}
        Wait Until Keyword Succeeds    10x    1s    Click Element    //span[normalize-space()='Yes']
    END    
User login into Ensite
    [Arguments]    ${email}    ${password}

    ${ENSITE_EMAIL_FIELD}=    Set Variable    xpath=//input[@name='email']
    ${ensite_base_url}=       Get Environment Variable    ENSITE.BASEURL

    Launch Browser    ${ensite_base_url}    ${CHROME}

    Wait Until Element Is Visible    ${ENSITE_ADMIN_EMAIL}    5s
    Input Text    ${ENSITE_ADMIN_EMAIL}    ${email}
    Input Text    ${ENSITE_ADMIN_PASS}     ${password}

    Click Element    ${ENSITE_LOGIN_BUTTON}

    Wait Until Element Is Visible
    ...    ${Home_TAB}
    ...    timeout=${WAIT_TIMEOUT_MIN}
    ...    error=${Home_TAB}



Survey Request Assigned To Surveyor Successfully
    User login into Ensite    %{EN.ADMIN.USERNAME}    %{EN.ADMIN.PASSWORD}
    User Navigates To The Workorder Module    ADMIN
    Wait Until Keyword Succeeds    15x     1s   Wait Until Element Is Visible   ${ENSITE_LOCAL_SEARCH}   5s
    Sleep   7s   
    Click Element    ${ENSITE_LOCAL_SEARCH} 
    #${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Input Text       ${ENSITE_LOCAL_SEARCH}  ${random_fullname}
    Sleep    3s 
    Wait Until Keyword Succeeds    15x     1s   Wait Until Element Is Visible   ${ENSITE_LOCAL_ASSIGN}   2s
    Click Element   ${ENSITE_LOCAL_ASSIGN}
    Wait Until Keyword Succeeds    15x     2s   Wait Until Element Is Visible   ${perf_Type1}   3s
    Wait Until Keyword Succeeds    15x     2s   Click Element    ${perf_Type1}
    Sleep    2s
    Press Keys       ${perf_Type1}    ARROW_DOWN
    Sleep    1s
    Press Keys       ${perf_Type1}    ARROW_DOWN
    Sleep    1s
    Press Keys       ${perf_Type1}    ENTER
    Sleep   3s
    Click Survey Item   xpath=//label[@for="mat-slide-toggle-1-input"]
    Sleep   5s
    Wait Until Element Is Visible   ${Survey_name1}   7s
    ${textr}=    Get Text    //span[contains(@class,'mat-tooltip-trigger')][contains(text(),'-')]
    Log To Console    ${textr}   
    Set Test Variable   ${textr}
    Sleep   1s
    Wait Until Keyword Succeeds    15x     1s   Wait Until Element Is Visible   ${RANDOM_SURVEYOY}   2s
    Sleep   1s 
    Click Element    ${RANDOM_SURVEYOY} 
    Sleep    1s
    Optional Yes Click
    Sleep   1s
    Wait Until Keyword Succeeds    12x    1x    Click Element    ${Confirm_locyes}    
    Wait Until Keyword Succeeds    10x    1s    Wait Until Element Is Visible    //div[@id="toast-container"]    5s
User check status of survey after assign survey request to Ensite
    [Arguments]    ${expected_status}=Assigned
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Workorder Module    ${POSTCL}
    Wait Until Keyword Succeeds    15x     1s   Wait Until Element Is Visible   ${ENSITE_LOCAL_SEARCH}   5s
    Sleep   7s   
    Click Element    ${ENSITE_LOCAL_SEARCH} 
    Input Text       ${ENSITE_LOCAL_SEARCH}  ${random_fullname}
    Sleep    3s 
    Click Element    ${SURVEY_REQUEST_DETAILS}
    ${status_text}=    Get Text    xpath=//td[contains(@class,'cdk-column-Status')]//div
    Should Be Equal    ${status_text}    ${expected_status}












