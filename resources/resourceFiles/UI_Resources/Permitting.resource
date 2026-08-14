*** Settings ***
Library     Dialogs
Resource    ../../../resources/resourceFiles/global.resource


*** Variables ***
${PDF_FILE_PATH}                    ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf
${WMADMIN}                          wattmonkadmin
${PRECL}                            prepaidclient
${POSTCL}                           postpaidclient
# locators
${PERMITTING_MODULE}                //div[@id="permitting"]
${PERMITTING_ADD_FORM}              //*[@id="btn_design_list_openSiteAssessment"]
${HOME_OWNERS_NAME}                 //input[@placeholder='eg: John']
${HOME_OWNERS_ADDRESS}              //*[@id="input_address"]
${HOME_OWNERS_Email_ADDRESS}        //input[@id='input_email_permitting']
${HOME_OWNERS_AHJ_NAME}           //mat-select[@id='input_pto_form_ahj']
${HOME_OWNERS_AHJ_DROP}             //input[@placeholder='Search']
${AHJ_NAME}                         //span[text()=" Boise City city "]
${PHONE_NUMBER_LOC}                 //input[@type="tel"]
${SYSTEM_DESAIGN_DOC}               //input[@id='systemdesignid']
${HOME_OWNER_CONTRACT}              //input[@id="homeownerid"]
${PERMITTING_COMMENTS}              //*[@id="textarea_assessmentform_permitting_comment"]
${SUBMIT_PAY_BUTTON}                //button[.//span[normalize-space(text())="Submit & pay"]]
# ${CANCEL_PAYMENT}    //button[.//span[normalize-space(.)="Cancel"]]
${CANCEL_PAYMENT}                   //span[normalize-space()='Cancel']
${CONFIRM_PAYMENT}                  //span[normalize-space()='Confirm']
${SKIP_LOCATOR}                     //button[text()="Skip"]
${COMPANY_LOC}                      //span[text()="Please select the company."]
${COMPANY_VAL_LOC}                  //mat-option//span[normalize-space(.)="Plexus Posp"]
${Submit_PERMIT_LOC}                //button[contains(@class,'mat-button-base')][.//span[normalize-space(.)='Submit']]
${REQUEST_NAME}                     //div[@class='d-flex align-items-center']
${GLOBAL_REQUEST_NAME}              (//span[@class='mat-option-text']//p[contains(@class,'truncate')])[1]
${EDIT_CONFIRM_BUTTON}              //button[@id="btn_form_permitting_submit"]
${UPDATE_SUCCESS_MSG}               //div[@id="toast-container"]
${GLOBAL_ASSIGN_BUTTONPERMITING}    //button[@id="btn_masterdetailpage_permitting_assign"]
${GLOBAL_SEARCH}                    //search[@id="searchbar"]
${GLOBAL_SEARCH_INPUT}              //input[@id="searchinput"]
${CLOSEBUTTON_DETAILSPAGE}          //button[@id="btn_masterdetailpage_close"]
${LOCAL_ASSIGN_BUTTON}              //span[normalize-space()='Assign']
${COMPANY_NAME1}                    //p[normalize-space()='IRCTC']
${CLIENT_NAME}                      //p[normalize-space()='Loyce Hermann']
${PERMITTING_ADDRESS}               //p[normalize-space()='1122 King Rd, Moscow, ID 83843, USA']
${ORDERS_TRANSACTION}               //div[@id='transaction']
${ORDER_LOCAL_SEARCH}               //input[@id='input_order_search']
${SERVICES_ORDER}                   //span[@class='ng-star-inserted'][normalize-space()='Permitting']
${REQUEST_NAME_ORDER}               //td[@id='it_fetchSurveyDetails']
${REQUEST_AMOUNT}                   //tbody/tr[1]/td[5]/div[1]/span[1]
${PAYMENT_STATUS}                   (//*[text()=' Succeeded'])[1]
${REMAINING_AMOUNT}                 //th[normalize-space()='Transaction']
${submit_buttonloc}                 //button[.//span[normalize-space(text())="Submit"]]
${SUBMIT_PAY_BUTTON}                //button[.//span[normalize-space(.)='Submit & pay']]
# ${CANCEL_PAYMENT}    //button[.//span[normalize-space()='Cancel']]
${CANCEL_PAYMENT}                   //mat-dialog-container[not(@aria-hidden='true')]//button[.//span[normalize-space(.)='Cancel']]
${SSSKIP_LOCATOR}                   //button[normalize-space(.)="Skip"]
${COMPANY_LOC}                      //span[text()="Please select the company."]
${COMPANY_VAL_LOC}                  //mat-option//span[normalize-space(.)="Plexus Posp"]
${Submit_PERMIT_LOC}                //button[contains(@class,'mat-button-base')][.//span[normalize-space(.)='Submit']]
${False}                            False
${True}                             True
${PERMITTING_LOCAL_SEARCH}          //input[@id="input_design_prelim_listing_searchInputControl"]
${EDIT_PERMITTING}                  //button[.//p[normalize-space()='Edit']]
${PERMITTING_REQUEST_COUNT}         //span[@class='badge'][1]
${PERMITTING_DETAILS_PAGE}          //td[@id="list_design_permitting_customerDetails"][1]
${STATUS}                           //p[normalize-space()='Unassigned']
${CLOSE_DETAILSPAGE}                //button[@id="btn_masterdetailpage_close"]
${ACCEPT_BUTTON}                    //button[@id="btn_design_permitting_assign"]
${ASSIGN_OPERATOR}                  //button[@id="btn_listing_permitting_assign"]
${SEARCH_OPERATOR}                  //input[@id='input_prelim_form_searchInputControl']
${ASSIGN_OPERATOR1}                 //button[@id="assignDesign"]
${PERMITTING_DETAILS_PAGE}          //td[@id='list_design_prelim_customerDetails']
${OPERATOR_LOCAL_SEARCH}            //input[@id="input_pto_listing_searchInputControl"]
${PERMITTINGFILE_UPLOAD}            //input[@id='permitting_permittingfileid']
${PERMITTING_COMPLETE_BUTTON}       //button[@id='detail_pto_ptoComplete']
${PERMITTING_COMPLETED}             //div[@id="Permitting Completed"]
${FINAL_INSPECTION}                 //div[@id="Final Inspection Requested"]
${FINAL_INSPECTION_COMPLETED}       //div[@id="Final Inspection Completed"]


*** Keywords ***
User Navigates To The Permitting Module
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
        ...    Click Element    ${PERMITTING_MODULE}
    END
    # Wait Until Element Is Visible    ${PERMITTING_MODULE}    timeout=5s
    Scroll Element Into View    ${PERMITTING_MODULE}
    Click Element    ${PERMITTING_MODULE}
    Log    User successfully navigated to Permiittting module

create a new permitting.
    [Arguments]    ${PAYMENT_CONFIRM}=PRE    ${COMPANYNAME}=${True}
    ${random_fullname}=    Generate Prefixed Full Name
    ${Random_email}=    Get Random Email
    ${Random_mobileno}=    Generate Random Mobile Number
    Set Test Variable    ${random_fullname}
    Sleep    5s
    Wait Until Element Is Visible    ${PERMITTING_ADD_FORM}    timeout=10s
    Click Element    ${PERMITTING_ADD_FORM}
    Input Text    ${HOME_OWNERS_NAME}    ${random_fullname}    timeout=5s
    Sleep    10s
    Input Text    ${HOME_OWNERS_ADDRESS}    1122 King Rd
    Sleep    5s
    Press Keys    ${HOME_OWNERS_ADDRESS}    ARROW_DOWN
    Sleep    5s
    Press Keys    ${HOME_OWNERS_ADDRESS}    ENTER
    Sleep    5s
    Input Text    ${HOME_OWNERS_Email_ADDRESS}    ${Random_email}
    Sleep    5s
    Wait Until Keyword Succeeds    20x    2s    Wait Until Element Is Visible    ${HOME_OWNERS_AHJ_NAME}
    Click Element    ${HOME_OWNERS_AHJ_NAME}
    Sleep    3s
    Input Text    ${HOME_OWNERS_AHJ_DROP}    Boise City city
    Wait Until Element Is Visible    xpath=//span[contains(text(),"Boise City city")]    timeout=10s
    Sleep    3s
    Wait Until Keyword Succeeds    10s    1x
    ...    Click Element    xpath=//span[contains(text(),"Boise City city")]
    Input Text    ${PHONE_NUMBER_LOC}    ${Random_mobileno}
    Sleep    4s
    choose_file    ${SYSTEM_DESAIGN_DOC}    ${PDF_FILE_PATH}
    Sleep    4s
    choose_file    ${HOME_OWNER_CONTRACT}    ${PDF_FILE_PATH}
    Sleep    4s
    Input Text    ${PERMITTING_COMMENTS}    test

    IF    '${PAYMENT_CONFIRM}'=='PRE'
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${SUBMIT_PAY_BUTTON}
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${PAYMENT_CONFIRM}
    ELSE IF    '${PAYMENT_CONFIRM}'=='POST'
        Click Element    ${CONFIRM_PAYMENT}
    ELSE IF    '${PAYMENT_CONFIRM}'=='CANCEL'
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${SUBMIT_PAY_BUTTON}
        # Wait untill keyword succeeds    10s    1x    ${CANCEL_PAYMENT}
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${CANCEL_PAYMENT}
    ELSE
        IF    '${COMPANYNAME}'=='${True}'
            Click Element    ${COMPANY_LOC}
            Scroll Element Into View    ${COMPANY_VAL_LOC}
            Click Element    ${COMPANY_VAL_LOC}
            Click Button    ${Submit_PERMIT_LOC}
        END
    END

# force-submit (harmless if already clicked)
    Execute Javascript    var b=document.activeElement; if(b){try{b.click()}catch(e){}}

# wait for any material overlay/dialog (CI slow)
    Wait Until Keyword Succeeds
    ...    40x
    ...    1s
    ...    Execute Javascript
    ...    return document.querySelectorAll('.cdk-overlay-container .cdk-overlay-pane mat-dialog-container').length>0

# click Cancel inside the latest visible dialog (id OR text; one-line JS)
    Wait Until Keyword Succeeds
    ...    40x
    ...    1s
    ...    Execute Javascript
    ...    var d=document.querySelectorAll('.cdk-overlay-container .cdk-overlay-pane mat-dialog-container');var dlg=d[d.length-1]||document;var btn=dlg.querySelector('button#itCancel,button[id*="cancel" i]');if(!btn){btn=[...dlg.querySelectorAll('button,[role="button"],.mat-button-base')].find(x=>((x.textContent||x.innerText||x.getAttribute("aria-label")||"").toLowerCase().includes("cancel")));}if(!btn){return false;}btn.scrollIntoView({block:"center",inline:"center"});btn.click();return true;

User edit the permitting request from details page
    Sleep    4s
    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    # ${REQUEST_NAME}    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    # ${REQUEST_NAME}    Replace String    ${REQUEST_NAME}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${REQUEST_NAME}
    Click Element    ${REQUEST_NAME}
    Wait Until Element Is Visible    ${EDIT_PERMITTING}    3s
    Click Element    ${EDIT_PERMITTING}
    Sleep    3s
    Click Element    ${HOME_OWNERS_NAME}
    ${text}=    Get Element Attribute    ${HOME_OWNERS_NAME}    value
    WHILE    '${text}' != ''
        ${text}=    Get Element Attribute    ${HOME_OWNERS_NAME}    value
        Press Keys    ${HOME_OWNERS_NAME}    BACKSPACE
    END
    Sleep    2s
    ${random_fullname1}=    Generate Prefixed Full Name
    Input Text    ${HOME_OWNERS_NAME}    ${random_fullname1}
    Click Element    ${HOME_OWNERS_Email_ADDRESS}
    ${text}=    Get Element Attribute    ${HOME_OWNERS_Email_ADDRESS}    value
    WHILE    '${text}' != ''
        ${text}=    Get Element Attribute    ${HOME_OWNERS_Email_ADDRESS}    value
        Press Keys    ${HOME_OWNERS_Email_ADDRESS}    BACKSPACE
    END
    Sleep    2s
    ${Random_email1}=    Get Random Email
    Input Text    ${HOME_OWNERS_Email_ADDRESS}    ${Random_email1}
    Sleep    2s
    Wait Until Element Is Visible    ${EDIT_CONFIRM_BUTTON}
    Click Element    ${EDIT_CONFIRM_BUTTON}
    Wait Until Element Is Visible    ${UPDATE_SUCCESS_MSG}

Verify payment should be successfully done from global search
    Sleep    5s
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${GLOBAL_REQUEST_NAME}=    Replace String    ${GLOBAL_REQUEST_NAME}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${GLOBAL_REQUEST_NAME}    8s
    Sleep    5s
    Click Element    ${GLOBAL_REQUEST_NAME}
    Sleep    5s
    Wait Until Element Is Visible    ${GLOBAL_ASSIGN_BUTTONPERMITING}    12s
    Click Element    ${GLOBAL_ASSIGN_BUTTONPERMITING}
    Wait Until Element Is Visible    //span[normalize-space()='Confirm']    10s
    Sleep    2s
    Click Element    //span[normalize-space()='Confirm']
    # Sleep    5s
    # Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    2s
    #Wait Until Element Is Visible    ${CLOSEBUTTON_DETAILSPAGE}
    #Click Element    ${CLOSEBUTTON_DETAILSPAGE}

Verify that payment successfully done from local search.
    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${LOCAL_ASSIGN_BUTTON}
    Click Element    ${LOCAL_ASSIGN_BUTTON}
    Wait Until Element Is Visible    ${CONFIRM_PAYMENT}
    Sleep    5s
    Click Element    ${CONFIRM_PAYMENT}
    Sleep    5s

Verify details page of permitting request
    [Arguments]    ${company_name}=RES    ${client_name}=RES

    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    ${HOME_OWNERS_NAME}=    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    # Wait Until Element Is Visible    ${HOME_OWNERS_NAME}    8s
    Sleep    5s
    # Click Element    ${HOME_OWNERS_NAME}
    # ${NAMESECc}    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    # Sleep    2s
    # Pause Execution
    Wait Until Element Is Visible    ${REQUEST_NAME}
    Click Element    ${REQUEST_NAME}
    IF    "${company_name}"=="RES"
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME1}=    Set Variable    //p[normalize-space()='IRCTC']
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}=    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    IRCTC    Ignore Case
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}=    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}=    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}=    Get Text    ${PERMITTING_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA

Verify Customer Column Count After Search
    [Arguments]    ${company_name}=RES    ${client_name}=RES
    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    ${HOME_OWNERS_NAME}=    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    Sleep    5s
    ${col_count}=    Get Element Count
    ...    xpath=//tbody[@role='rowgroup']/tr[@role='row']/td[@id='list_design_permitting_customerDetails']
    Log    Column count: ${col_count}
    # Pause Execution
    # Assertion -> count should be 1
    Should Be Equal As Integers    ${col_count}    1
    # Wait Until Element Is Visible    ${HOME_OWNERS_NAME}    8s
    Sleep    5s
    # Click Element    ${HOME_OWNERS_NAME}
    # ${NAMESECc}    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    # Sleep    2s
    # Pause Execution
    Wait Until Element Is Visible    ${REQUEST_NAME}
    Click Element    ${REQUEST_NAME}
    IF    "${company_name}"=="RES"
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME1}=    Set Variable    //p[normalize-space()='IRCTC']
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}=    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    IRCTC    Ignore Case
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}=    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}=    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}=    Get Text    ${PERMITTING_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA

Verify that payment should be successfully deducted from client wallet
    [Arguments]    ${PREAMOUNT}=TRUE
    Sleep    5s
    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${LOCAL_ASSIGN_BUTTON}
    Click Element    ${LOCAL_ASSIGN_BUTTON}
    Wait Until Element Is Visible    //span[normalize-space()='Confirm']
    Sleep    2s
    Click Element    //span[normalize-space()='Confirm']
    Wait Until Element Is Visible    //div[@id="toast-container"]

    Scroll Element Into View    ${ORDERS_TRANSACTION}
    Click Element    ${ORDERS_TRANSACTION}
    Wait Until Element Is Visible    ${ORDER_LOCAL_SEARCH}    5s
    Click Element    ${ORDER_LOCAL_SEARCH}
    Input Text    ${ORDER_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Keyword Succeeds    15x    1s     Wait Until Element Is Visible    ${SERVICES_ORDER}    3s
    ${SERVICES_ORDER}=    Get Text    ${SERVICES_ORDER}
    Should Be Equal    ${SERVICES_ORDER}    Permitting
    Sleep    2s
    ${SERVICES_ORDER}=    Get Text    ${REQUEST_NAME_ORDER}
    Sleep    2s
    Should Be Equal    ${SERVICES_ORDER}    ${random_fullname}    ignore_case=True
    Sleep    2s
    ${text}=    Get Text    ${REQUEST_AMOUNT}
    IF    "${PREAMOUNT}"=="${True}"
        Should Be Equal As Strings    ${text}    $80.00
    ELSE
        Should Be Equal As Strings    ${text}    $0.00
    END
    ${text}=    Get Text    ${PAYMENT_STATUS}
    Should Be Equal    ${text}    Succeeded
    ${text}=    Get Text    ${REMAINING_AMOUNT}
    Should Not Be Equal    ${text}    $00.00
    # Pause Execution
    ${raw}=    Get Current Date
    ${orderdate}=    Convert Date    ${raw}    date_format=%Y-%m-%d %H:%M:%S.%f    result_format=%d %b %Y
    Log    ${orderdate}

Verify that details page of permitting request
    [Arguments]    ${company_Rname}=RES    ${client_name}=RE    ${PERMITTING_STATUSS}=CLIENT

    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}

    Wait Until Element Is Visible    ${PERMITTING_REQUEST_COUNT}    2s
    ${raw}=    Get Text    ${PERMITTING_REQUEST_COUNT}
    ${count}=    Convert To Integer    ${raw}
    Should Be Equal As Integers    ${count}    1

    ${NAMESECc}=    Replace String    ${REQUEST_NAME}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${PERMITTING_DETAILS_PAGE}
    Click Element    ${PERMITTING_DETAILS_PAGE}

    IF    "${company_Rname}"=="RES"
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME_TEXT}=    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME_TEXT}    Irctc
    ELSE
        ${COMPANY_LOCATOR}=    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_LOCATOR}    3s
        ${COMPANY_NAME_TEXT}=    Get Text    ${COMPANY_LOCATOR}
        Should Be Equal    ${COMPANY_NAME_TEXT}    Plexus Posp
    END

    ${ADDRESS_TEXT}=    Get Text    ${HOME_OWNERS_ADDRESS}
    Should Be Equal    ${ADDRESS_TEXT}    1122 King Rd, Moscow, ID 83843, USA

    IF    "${client_name}"=="RE"
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME_TEXT}=    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME_TEXT}    Loyce Hermann
    ELSE
        ${CLIENT_LOCATOR}=    Set Variable    //p[normalize-space()='Plexus Super Admin']
        Wait Until Element Is Visible    ${CLIENT_LOCATOR}    3s
        ${CLIENT_NAME_TEXT}=    Get Text    ${CLIENT_LOCATOR}
        Should Be Equal    ${CLIENT_NAME_TEXT}    Plexus Super Admin
    END

    IF    "${PERMITTING_STATUSS}"=="CLIENT"
        ${STATUS_LOCATOR}=    Set Variable    xpath=//p[normalize-space()='Unassigned']
        Wait Until Element Is Visible    ${STATUS_LOCATOR}    3s
        ${STATUS_TEXT}=    Get Text    ${STATUS_LOCATOR}
        Should Be Equal    ${STATUS_TEXT}    Unassigned
    ELSE IF    '${PERMITTING_STATUSS}'=='INSPECTION COMPLETED'
        ${STATUS_LOCATOR}    Set Variable    xpath=//p[normalize-space()='Completed']
        Wait Until Element Is Visible    ${STATUS_LOCATOR}    3s
        ${STATUS_TEXT}    Get Text    ${STATUS_LOCATOR}
        Should Be Equal As Strings    ${STATUS_TEXT}    Both
    ELSE
        ${STATUS_LOCATOR}=    Set Variable    xpath=//p[normalize-space()='Accepted']
        Wait Until Element Is Visible    ${STATUS_LOCATOR}    3s
        ${STATUS_TEXT}=    Get Text    ${STATUS_LOCATOR}
        Should Be Equal    ${STATUS_TEXT}    Accepted
    END

user verify the permitting request details from wattmonk side and accept and assign to operator
    [Arguments]    ${company_name}=RES    ${client_name}=RES
    The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User Navigates To The permitting Module    ${WMADMIN}
    Wait Until Element Is Visible    ${PERMITTING_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${PERMITTING_LOCAL_SEARCH}
    Input Text    ${PERMITTING_LOCAL_SEARCH}    ${random_fullname}
    #Verify details page of permitting request    RES
    #Wait Until Element Is Visible    ${CLOSE_DETAILSPAGE}    2s
    #Click Element    ${CLOSE_DETAILSPAGE}
    Sleep    2s
    Wait Until Element Is Enabled    ${ACCEPT_BUTTON}    2s
    Click Element    ${ACCEPT_BUTTON}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    2s
    Wait Until Element Is Enabled    ${ASSIGN_OPERATOR}    2s
    Click Element    ${ASSIGN_OPERATOR}
    Wait Until Element Is Enabled    ${SEARCH_OPERATOR}    2s
    Sleep    3s
    Input Text    ${SEARCH_OPERATOR}    Wattmonk New Operator
    Sleep    2s
    Click Element    ${ASSIGN_OPERATOR1}
    Sleep    10s
    #Wait Until Element Is Visible    //div[@id="toast-container"]

user verify and complete permitting request from operator side
    [Arguments]    ${company_name}=RES    ${client_name}=RES
    The user opens the wattmonk URL    %{WM.INTERCONNECTIONOPERATOR}    %{WM.INTERCONNECTIONOPERATOR.PSW}
    User Navigates To The permitting Module    ${WMADMIN}
    Wait Until Element Is Visible    ${OPERATOR_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${OPERATOR_LOCAL_SEARCH}
    Input Text    ${OPERATOR_LOCAL_SEARCH}    ${random_fullname}
    Sleep    8s
    Wait Until Element Is Visible    //td[@id='list_design_prelim_customerDetails']
    Click Element    //td[@id='list_design_prelim_customerDetails']
    Sleep    2s
    Choose File    ${PERMITTINGFILE_UPLOAD}    ${PDF_FILE_PATH}
    Sleep    2s
    Wait Until Element Is Enabled    ${PERMITTING_COMPLETE_BUTTON}
    Click Element    ${PERMITTING_COMPLETE_BUTTON}
    Sleep    15s
    #Wait Until Element Is Visible    ${UPDATE_SUCCESS_MSG}    15s
    Wait Until Element Is Visible    ${PERMITTING_COMPLETED}
    Click Element    ${PERMITTING_COMPLETED}
    Wait Until Element Is Visible    ${OPERATOR_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${OPERATOR_LOCAL_SEARCH}
    Input Text    ${OPERATOR_LOCAL_SEARCH}    ${random_fullname}
    Sleep    8s
    Wait Until Element Is Visible    //td[@id='list_design_prelim_customerDetails']
    Click Element    //td[@id='list_design_prelim_customerDetails']
    Sleep    2s
    Choose File    ${PERMITTINGFILE_UPLOAD}    ${PDF_FILE_PATH}
    Sleep    2s
    Wait Until Element Is Enabled    ${PERMITTING_COMPLETE_BUTTON}
    Click Element    ${PERMITTING_COMPLETE_BUTTON}
    Sleep    15s
    Wait Until Element Is Visible    ${FINAL_INSPECTION}
    Click Element    ${FINAL_INSPECTION}
    Wait Until Element Is Visible    ${OPERATOR_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${OPERATOR_LOCAL_SEARCH}
    Input Text    ${OPERATOR_LOCAL_SEARCH}    ${random_fullname}
    Sleep    8s
    Wait Until Element Is Visible    //td[@id='list_design_prelim_customerDetails']
    Click Element    //td[@id='list_design_prelim_customerDetails']
    Sleep    2s
    Choose File    ${PERMITTINGFILE_UPLOAD}    ${PDF_FILE_PATH}
    Sleep    2s
    Wait Until Element Is Enabled    ${PERMITTING_COMPLETE_BUTTON}
    Click Element    ${PERMITTING_COMPLETE_BUTTON}
    Sleep    15s
    Wait Until Element Is Visible    ${FINAL_INSPECTION_COMPLETED}
    Click Element    ${FINAL_INSPECTION_COMPLETED}
     Wait Until Element Is Visible    ${OPERATOR_LOCAL_SEARCH}    5s
    Sleep    5s
    Click Element    ${OPERATOR_LOCAL_SEARCH}
    Input Text    ${OPERATOR_LOCAL_SEARCH}    ${random_fullname}
    Sleep    8s
    Wait Until Element Is Visible    //td[@id='list_design_prelim_customerDetails']
    Click Element    //td[@id='list_design_prelim_customerDetails']
    Sleep    2s
    





    
