*** Settings ***
Resource    ../../../resources/resourceFiles/global.resource
Library     Telnet


*** Variables ***
${UPLOAD_INPUT}                 id=dropzone_pestamp_form_roofphoto
${PDF_FILE_PATH}                ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf
${OTHER_ATTACHMENTS}            id=dropzone_pestamp_form_otherattachments
${PLAN_SETATTACH}               id=dropzone_pestamp_form_planset
${ATTIC_PHOTO}                  id=dropzone_pestamp_form_atticphoto
${WMADMIN}                      wattmonkadmin
${PRECL}                        prepaidclient
${POSTCL}                       postpaidclient

# locators
${PEStamp_MENU}                 //div[@id='pestamp']
${PEStamp_FORM}                 //span[normalize-space(text())='+ PE Stamp']

${INPUT_NAME1}                  //input[@placeholder='Enter name']
${INPUT_EMAIL1}                 //input[@data-placeholder="Enter email"]
${INPUT_ADDRESS}                //input[@id='input_address']
${PROPERTY_TYPE_RESIDENTIAL}    //label[@for='rdbtn_pestamp_form_residential-input']
${PROPERTY_TYPE_COMMERCIAL}     //label[@for="rdbtn_pestamp_form_commercial-input"]
${RESIDENTIAL_TYPE_HOUSE}       //label[@for='rdbtn_pestamp_form_house-input']
${RESIDENTIAL_TYPE_CARPORT}     //input[@id='rdbtn_pestamp_form_carport-input']
${COMMERCIAL_TYPE_BUILDING}     //label[@for="rdbtn_pestamp_form_detachedbuildingorshop-input"]
${MOUNTING_TYPE_ROOF}           //label[@for="rdbtn_pestamp_form_roof-input"]
${MOUNTING_TYPE_GROUND}         //label[@for="rdbtn_pestamp_form_ground-input"]
${MOUNTING_TYPE_BOTH}           //label[@for="rdbtn_pestamp_form_both-input"]
${STAMPING_TYPE_EMAIL}          //label[@for="rdbtn_pestamp_form_emailcopy-input"]
${STAMPING_TYPE_WETSTAMP}       //input[@id='rdbtn_pestamp_form_hardcopy-input']
${STAMPING_TYPE_BOTHSTAMP}      //input[@id='rdbtn_pestamp_form_stamping_both-input']
${HARDCOPY_NUMBER}              //input[@placeholder='eg. 1-99']
${PHONE_NUMBER}                 //input[@placeholder='eg. 0123456789']
${SHIPPING_ADDRESS}             //div[@class='mat-form-field-infix ng-tns-c59-82']//input[@id='input_address']
${CONTACT_PERSON}               //input[@id='input_pestamp_form_contact_person']
${REQUEST_TYPE_STRUCTURAL}      //label[@for="rdbtn_pestamp_form_structural-input"]
${REQUEST_TYPE_ELECTRICAL}      //label[@for="rdbtn_pestamp_form_electrical-input"]
${REQUEST_TYPE_PESTAMP}         //input[@id='rdbtn_pestamp_form_requesttypestampall-input']
${REQUEST_TYPE_BOTH}            //label[@for='rdbtn_pestamp_form_requesttypeboth-input']
${JOB_TYPE_PV}                  //label[@for="rdbtn_pestamp_form_pv-input"]
${JOB_TYPE_BATTERY}             //label[@for="rdbtn_pestamp_form_battery-input"]
${LOCK_PDF_YES}                 //input[@id='rdbtn_pestamp_form_lockpdfyes-input']
${LOCK_PDF_NO}                  //label[@for="rdbtn_pestamp_form_lockpdfno-input"]
${3rd_PARTY_STAMPING_YES}       label[@for='rdbtn_pestamp_form_thirdpartystampingyes-input'] span[class='mat-radio-outer-circle']
${3rd_PARTY_STAMPING_NO}        //label[@for="rdbtn_pestamp_form_thirdpartystampingno-input"]
${ADD_ON_EQUIPMENTS}            //span[text()="Please select Add on Equipment"]
${ADD_VALUEON_EQUIPMENTS}       //mat-option//span[text()="EV Charger + Generator"]
${COMMENTS}                     //textarea[@id='input_pestamp_form_comments']
${SUBMIT_PESTAMP}               //span[text()="Submit"]
${GLOBAL_SEARCH_LOC}            //button[.//mat-icon[text()='search']]
${GlOBAL_TABEL_LOC}             //button[.//mat-icon[text()='search']]
${ADDRESS_DROP_LOC}             (//*[contains(text(),"1122 King Rd")])[1]
# //span//p[@class="w-1/6 truncate ng-tns-c337-3"]
#
${PAYMENT_CONFIRM}              //span[text()="Confirm"]
${Payment_cancelS}              //button[@id="btn_pestamp_order_close"]
${COMPANY_NAME_LOC}             //span[text()="Please select the company."]
${COMPANY_NAME_SEARCH}          //mat-option//span[text()=" Plexus Posp "]
${GLOBAL_SEARCH}                (//button[contains(@class, 'mat-icon-button')]//*[name()='svg'])[2]
${GLOBAL_SEARCH_INPUT}          //input[@id="searchinput"]
${BACKDROP}                     //div[contains(@class,'cdk-overlay-backdrop') and contains(@class,'cdk-overlay-backdrop-showing')]
${PESTAMP_REQUEST}              (//span[@class='mat-option-text'])[1]
${NAMESEC}                      //span[@class='mat-option-text']//p[normalize-space(.)="random_name"]
${Assign}                       //button[@id="btn_pestamp_assign"]
${LOCAL_ASSIGN}                 //input[@id="input_pestamp_list_search"]
${PESTAMP_REQUEST_LOCAL}        (//button[@id="btn_pestamp_list_assign"])[1]
${NAMESEC1}                     //div[@class='flex text-sm ng-star-inserted']//p[@class='mat-tooltip-trigger max-w-36 truncate ... ng-star-inserted']
${LOCAL_PAYMENT_CONFIRM}        //button[@id='btn_pestamp_order_confirm']
# //button/span[text()='Confirm']
${SUCCESS_POPUP}                //div[@id="toast-container"]
${EDIT_PESTAMP}                 //button[.//p[normalize-space()='Edit']]
# //button[@id='btn_masterdetailpage_prelim_onEditClick' and .//p[normalize-space()='Edit']]
${UPDATE_PESTAMP_FORM}          //button[@id='btn_pestamp_form_update']
${MOUNTINGTYPE_CARPORT}         //label[@for="mountingbtn_pestamp_form_carport-input"]
${CHECKBOX_LOC}                 //label[@for="checkbox_pestamp_all-input"]
${REQUEST_COUNT}                //span[@class='badge'][1]
${ORDERS_TRANSACTION}           //div[@id='transaction']
${ORDER_LOCAL_SEARCH}           //input[@id='input_order_search']
${LSERVICES_ORDER}              //span[@class='ng-star-inserted'][normalize-space()='PE Stamp']
${REQUEST_NAME_ORDER}           //td[@id='it_fetchSurveyDetails']
${REQUEST_AMOUNT}               //tbody/tr[1]/td[5]/div[1]/span[1]
${PAYMENT_STATUS}               (//*[text()=' Succeeded'])[1]
${REMAINING_AMOUNT}             //th[normalize-space()='Transaction']
${ORDER_DATE}                   (//td[contains(@class,'cdk-column-date')]//span)[1]
#    //td//span[normalize-space(.)="date_current"]
# ${COMPANY_NAME1}    //*[normalize-space(text())="company_name"]
${LCOMPANY_NAME1}               //mat-tab-body //div//p[contains(normalize-space(.),"Irctc")]
${PESTAMP_DETAILS_PAGE}         //td[@id="tab_pestamp_list_getdetailpage"][1]
${PESTAMP_ADDRESS}              //p[normalize-space()='1122 King Rd, Moscow, ID 83843, USA']
${CLIENT_NAME}                  //p[normalize-space()='Loyce Hermann']
${STAMPING_TYPE}                //p[normalize-space(.)='Structural']
${HARD_COPIES}                  (//div/p[normalize-space(text())='NA' or normalize-space(text())='N/A'])[1]
${SHIPPING_ADDRESS1}            (//div/p[normalize-space(text())='NA' or normalize-space(text())='N/A'])[2]
${PHONE_NUMBER1}                (//div/p[normalize-space(text())='NA' or normalize-space(text())='N/A'])[3]
${MOUNTING_TYPE}                //p[normalize-space()='Roof']
${PROPERTY_TYPE}                //p[normalize-space()='Residential']
${STATUS}                       //p[normalize-space()='Unassigned']
${JOB_TYPELOC}                  //p[normalize-space()='Pv']
${CLOSEBUTTON_DETAILSPAGE}      //button[@id="btn_masterdetailpage_close"]
${IN_STAMPING_TAB}              //span[normalize-space()='In Stamping']
${PE_SEARCH}                    //input[@id='input_pestamp_assignpesuperadmin_search']
${PE_NAME}                      //button[@id="btn_pestamp_assignpesuperadmin_assign"]
${PE_ENGINEER_SEARCH}           //input[@id='input_pestamp_assignpeengineer_search']
${PE_ENGINEER_ASSIGN}           //button[@id="btn_pestamp_assignpeenginner_assign"]
${USER_PROFILE}                 //button[@id='profile']//span[@class='mat-button-wrapper']
${SIGN_OUT}                     //button[@id='btn_profile_onSignout']
${UPLOAD_STAMPFILE}             //input[@id='undefined']
${STAMPFILE_SUBMIT}             //button[@id="btn_pestamp_submitpestamp"]
${COMMENTS2}                    //textarea[@id="input_masterdetailpage_pestamp_comments"]
${PESTAMP_CHECKBOX}             //span[@class='mat-checkbox-inner-container']
${ACCEPT_BUTTONLOC}             //button[@id="btn_pestamp_accept"]
${ASSIGN_PE}                    //button[@id='btn_pestamp_assign']//span[@class='mat-button-wrapper'][normalize-space()='Assign']
${RAISE_PIL}                    //button[@id="btn_permit_design_raisepil"]
${PERMIT_NUMBER}                //input[@placeholder='Enter Building Permit Number']
${AHJ_ADDRESS}                  //div[@class='mat-form-field-infix ng-tns-c59-359']
${STAMP_DESIGN}                 //input[@id="dropzone_pil_form_stampdesign"]
${INSTALLATION_PHOTOS}          //input[@id="dropzone_pil_form_installationphoto"]
${PIL_SUBMIT}                   //button[@id="btn_pil_form_add"]
${PIL_CONFIRM}                  //button[@id="btn_pestamp_order_confirm"]
${RAISE_PTO}              //button[@id='btn_permit_design_raisepto'][2]
${UTILITY_COMPANY}               //*[@id='input_pto_form_utilityCompany']
${ONE_YEAR_PRODUCTION}           //input[@id='input_pto_form_oneyearProduction']
${THREE_YEAR_PRODUCTION}         //input[@id='input_pto_form_threeyearProduction']
${PTO_PHONE}                     //input[@id="input_pto_form_phone"]
${SYSTEM_DESIGN_ATTACHMENT}      //input[@id='systemdesignid']
${UTILITY_BILL}                  //input[@id="utilitybillsid"]
${HOME_OWNER_AATTACHEMNT}        //input[@id="homeownerid"]
${PTO_RAISE_COMMENT}             //textarea[@id="textarea_assessmentform_prelim_comment"]
${SUBMIT_PAY}                    //button[@id='pil_submit']
${PTO_CONFIRM}                   //button[@id="_itConfirm"]
${PIL_SECTION}                   //div[@id='PIL']//div[@class='flex justify-between w-100 align-items-center px-3']
${PIL_ASSIGN}                    //button[@id="btn_pestamp_list_assign"]
${GLOBAL_CLOSE}                  //*[@id="closesearch"]
${PRIORITY_CHECKBOX}             //*[@id="checkbox_priority"]
${Delivered_SECTION}             //div[@id="Delivered"]
${RESTAMP_BUTTON}                //button[@id="btn_pestamp_list_restamping"]
${UPDATE_RESTAMP_BUTTON}         //button[@id="btn_pestamp_revision_submit"]
${RESTAMP_PLANSET_ATTACHMENT}    (//ngx-dropzone//input[@id="undefined"])[1]
${RESTAMP_COMMENTS}              //textarea[@id="input_pestamp_revision_comments"]
${ON_HOLD}                       //button[@id="btn_pestamp_onhold"]
${HOLD_UNHOLD_REASON}            //textarea[@id="input_pestamp_unhold_reason"]
${HOLD_ATTACHMENT1}              //input[@id="undefined"]
${HOLD_SUBMIT}                   //button[@id="btn_pestamp_unhold_submit"]
${UNHOLD_BUTTON1}                 //button[@id="btn_pestamp_unhold"]
${UNHOLD_SUBMIT}                 //button[@id="btn_pestamp_unhold_submit"]



# ${JOB_PV+BATTERYLOC}    //label[@for='rdbtn_pestamp_form_requesttypeboth-input']
# locators


*** Keywords ***
User Navigates To The Pestamp Module
    [Arguments]    ${Signin_verification}=${PRECL}
    IF    '${Signin_verification}' == 'prepaidclient'
        Click Element    ${CLOSED_DEMO_POPOPLOC}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE IF    "${Signin_verification}" == "postpaidclient"
        Click On Element Via UI    ${SKIP_LOCATOR}    wait_timeout=${WAIT_TIMEOUT_MIN}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE
        Wait Until Keyword Succeeds    12s    1x
        ...    Click Element    ${PEStamp_MENU}
    END
    Wait Until Keyword Succeeds    12s    1x
    ...    Click Element    ${PEStamp_MENU}
    Log    User successfully navigated to Prstamp module

 user create a new PE stamp
    [Arguments]
    ...    ${Navigate}=${False}
    ...    ${Property Type}=Residendial
    ...    ${MOUNTING TYPE}=ROOF
    ...    ${Request Type}=Structural
    ...    ${Job Type}=PV
    ...    ${COMPANY_NAME}=${False}
    ...    ${PAYMENT_CONFIRM}=PRE
    ${Random_email}    Get Random Email
    ${random_fullname}    Generate Prefixed Full Name
    Set Test Variable    ${random_fullname}
    IF    "${Navigate}"=="${TRUE}"
        User Navigates To The Pestamp Module    ${POSTCL}
    END
    #When User Navigates To The Pestamp Module    ${POSTCL}
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PEStamp_FORM}
    Click Element    ${PEStamp_FORM}

    Set Text On Element Via UI    ${random_fullname}    ${INPUT_NAME1}
    Set Text On Element Via UI    ${Random_email}    ${INPUT_EMAIL1}
    Input Text    ${INPUT_ADDRESS}    1122 King Rd
    Wait Until Element Is Visible
    ...    xpath=//div[contains(@class,"pac-item") and contains(.,"1122 King Rd")]
    ...    timeout=5s
    Sleep    3s
    Click Element    xpath=//div[contains(@class,"pac-item") and contains(.,"1122 King Rd")]
    IF    '${COMPANY_NAME}' == '${True}'
        Wait Until Element Is Visible    ${COMPANY_NAME_LOC}    3S
        Click Element    ${COMPANY_NAME_LOC}
        Wait Until Element Is Visible    ${COMPANY_NAME_SEARCH}    timeout=10s
        Click Element    ${COMPANY_NAME_SEARCH}
    END

    IF    "${Property Type}"=="Residendial"
        # Wait Until Element Is Visible    ${PROPERTY_TYPE_RESIDENTIAL}    timeout=3s
        Click Element    ${PROPERTY_TYPE_RESIDENTIAL}
        Click Element    ${RESIDENTIAL_TYPE_HOUSE}
    ELSE
        Click Element    ${PROPERTY_TYPE_COMMERCIAL}
        Wait Until Element Is Visible    ${COMMERCIAL_TYPE_BUILDING}
        Click Element    ${COMMERCIAL_TYPE_BUILDING}
    END

    IF    "${MOUNTING TYPE}"=="ROOF"
        Click Element    ${MOUNTING_TYPE_ROOF}
    ELSE IF    "${MOUNTING TYPE}"=="GROUND"
        Click Element    ${MOUNTING_TYPE_GROUND}
    ELSE IF    "${MOUNTING TYPE}"=="CARPORT"
        Click Element    ${MOUNTINGTYPE_CARPORT}
    ELSE
        Click Element    ${MOUNTING_TYPE_BOTH}
    END
    Click Element    ${STAMPING_TYPE_EMAIL}

    IF    "${Request Type}"=="Structural"
        Wait Until Element Is Visible    ${REQUEST_TYPE_STRUCTURAL}    timeout=5s
        Click Element    ${REQUEST_TYPE_STRUCTURAL}
    ELSE IF    "${Request Type}"=="Electrical"
        Click Element    ${REQUEST_TYPE_ELECTRICAL}
    ELSE IF    "${Request Type}"=="PEStamp "
        Click Element    ${REQUEST_TYPE_PESTAMP}
    ELSE
        Click Element    ${REQUEST_TYPE_BOTH}
    END
    IF    "${Job Type}"=="PV"
        Wait Until Element Is Visible    ${REQUEST_TYPE_STRUCTURAL}    timeout=3s
        Click Element    ${REQUEST_TYPE_STRUCTURAL}
    ELSE IF    "${Job Type}"=="PVBattery"
        Click Element    ${REQUEST_TYPE_STRUCTURAL}
    ELSE IF    "${Job Type}"=="Battery"
        Click Element    ${JOB_TYPE_BATTERY}
    ELSE
        Click Element    ${REQUEST_TYPE_BOTH}
    END
    Click Element    ${LOCK_PDF_NO}
    Click Element    ${3rd_PARTY_STAMPING_NO}
    Click Element    ${ADD_ON_EQUIPMENTS}
    Wait Until Element Is Visible    ${ADD_VALUEON_EQUIPMENTS}    3s
    Click Element    ${ADD_VALUEON_EQUIPMENTS}
    # Click Element    ${ADD_VALUEON_EQUIPMENTS}

    IF    "${Request Type}" == "Electrical"
        Choose File    ${OTHER_ATTACHMENTS}    ${PDF_FILE_PATH}
        Choose File    ${PLAN_SETATTACH}    ${PDF_FILE_PATH}
    ELSE
        Choose File    ${UPLOAD_INPUT}    ${PDF_FILE_PATH}
        Choose File    ${OTHER_ATTACHMENTS}    ${PDF_FILE_PATH}
        Choose File    ${PLAN_SETATTACH}    ${PDF_FILE_PATH}
        Choose File    ${ATTIC_PHOTO}    ${PDF_FILE_PATH}
    END

    Set Text On Element Via UI    speedtesting    ${COMMENTS}
    Sleep    3s
    IF    '${PAYMENT_CONFIRM}' == 'PRE'
        Wait Until Element Is Visible    ${PAYMENT_CONFIRM}    10s
        Click Element    ${PAYMENT_CONFIRM}
    ELSE IF    '${PAYMENT_CONFIRM}' == 'POST'
        Wait Until Element Is Visible    ${SUBMIT_PESTAMP}
        Click Element    ${SUBMIT_PESTAMP}
    ELSE
        Click Element    ${SUBMIT_PESTAMP}
        Sleep    5s
        Wait Until Element Is Visible    ${Payment_cancelS}    12s
        Click Element    ${Payment_cancelS}
    END

Verify PE stamp should be successfully created
    Element Should Be Visible    ${GLOBAL_SEARCH_LOC}    3s
    # Pause Execution

    # Click Element    ${GLOBAL_SEARCH_LOC}
    # Set Text On Element Via UI    ${random_fullname}    ${GLOBAL_SEARCH_LOC}
    # Sleep    3s
    # Element Should Be Visible    ${GlOBAL_TABEL_LOC}    3s
    # ${result}=    Get Text    ${GlOBAL_TABEL_LOC}
    # Should Be Equal    ${random_fullname}    ${result}
    # Clear Element    ${GlOBAL_TABEL_LOC}

user search a request for global domain and make payment
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${GLOBAL_SEARCH}
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${Assign}
    Click Element    ${Assign}
    Sleep    2s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    //button/span[text()='Confirm']
    Click Element    //button/span[text()='Confirm']

user search a request for local search and make payment
    [Arguments]    ${PREAMOUNT}=${True}
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Sleep    3s
    # Click Element    ${NAMESEC1}
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PESTAMP_REQUEST_LOCAL}
    Click Element    ${PESTAMP_REQUEST_LOCAL}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${LOCAL_PAYMENT_CONFIRM}
    Click Element    ${LOCAL_PAYMENT_CONFIRM}
    #Wait Until Element Is Visible    //div[@id="toast-container"]    10s

    Scroll Element Into View    ${ORDERS_TRANSACTION}
    Click Element    ${ORDERS_TRANSACTION}
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ORDER_LOCAL_SEARCH}
    Click Element    ${ORDER_LOCAL_SEARCH}
    Input Text    ${ORDER_LOCAL_SEARCH}    ${random_fullname}
    Sleep    5s
    Wait Until Element Is Visible    ${LSERVICES_ORDER}    5s
    ${LSERVICES_ORDER}    Get Text    ${LSERVICES_ORDER}
    Should Be Equal    ${LSERVICES_ORDER}    PE Stamp
    ${LSERVICES_ORDER}    Get Text    ${REQUEST_NAME_ORDER}
    Should Be Equal    ${LSERVICES_ORDER}    ${random_fullname}    ignore_case=True
    ${text}    Get Text    ${REQUEST_AMOUNT}
    IF    "${PREAMOUNT}"=="${True}"
        Should Be Equal As Strings    ${text}    $70.00
    ELSE
        Should Be Equal As Strings    ${text}    $0.00
    END
    ${text}    Get Text    ${PAYMENT_STATUS}
    Should Be Equal    ${text}     Succeeded
    ${text}    Get Text    ${REMAINING_AMOUNT}
    Should Not Be Equal    ${text}    $00.00
    # Pause Execution
    ${raw}    Get Current Date
    ${orderdate}    Convert Date    ${raw}    date_format=%Y-%m-%d %H:%M:%S.%f    result_format=%d %b %Y
    Log    ${orderdate}
    # Pause Execution
    # ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    ${xpath}      Set Variable    (//td//span[contains(@class,"text-sm")])[5]

    Wait Until Element Is Visible    ${xpath}    10s
    ${DATEST}    Get Text           ${xpath}

    Should Be Equal    ${DATEST}    ${orderdate}

user edit the pe stamp request from details page
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Sleep    3s
    Click Element    ${NAMESEC1}
    Wait Until Element Is Visible    ${EDIT_PESTAMP}    3s
    Click Element    ${EDIT_PESTAMP}
    Sleep    3s
    Click Element    ${INPUT_NAME1}
    ${text}    Get Element Attribute    ${INPUT_NAME1}    value
    WHILE    '${text}' != ''
        ${text}    Get Element Attribute    ${INPUT_NAME1}    value
        Press Keys    ${INPUT_NAME1}    BACKSPACE
    END
    Sleep    2s
    ${random_fullname1}    Generate Prefixed Full Name
    Input Text    ${INPUT_NAME1}    ${random_fullname1}
    Click Element    ${INPUT_EMAIL1}
    ${text}    Get Element Attribute    ${INPUT_EMAIL1}    value
    WHILE    '${text}' != ''
        ${text}    Get Element Attribute    ${INPUT_EMAIL1}    value
        Press Keys    ${INPUT_EMAIL1}    BACKSPACE
    END
    Sleep    2s
    ${Random_email1}    Get Random Email
    Input Text    ${INPUT_EMAIL1}    ${Random_email1}
    Sleep    2s
    Click Element    ${JOB_TYPE_BATTERY}
    Sleep    2s
    Click Element    ${UPDATE_PESTAMP_FORM}
    Sleep    2s
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${Random_email1}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Click Element    ${PESTAMP_REQUEST_LOCAL}
    Wait Until Element Is Visible    ${LOCAL_PAYMENT_CONFIRM}    10s
    Sleep    2s
    Click Element    ${LOCAL_PAYMENT_CONFIRM}
    Sleep    5s
    #Wait Until Element Is Visible    //div[@id="toast-container"]

Verify PE stamp should be successfully created before Payment
    [Arguments]
    ...    ${company_name}=RES
    ...    ${c_port}=ROOF
    ...    ${property}=RESI
    ...    ${job_type}=PV
    ...    ${company_ver}=RES
    ...    ${PE_STATUSS}='CLIENT'
    Sleep    5s
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}
    Sleep    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Sleep    5s
    # Click Element    ${NAMESEC1}
    Wait Until Element Is Visible    ${CHECKBOX_LOC}    2s
    Click Element    ${CHECKBOX_LOC}
    Wait Until Element Is Visible    ${REQUEST_COUNT}    2s
    ${raw}    Get Text    ${REQUEST_COUNT}
    ${count}    Convert To Integer    ${raw}
    Wait Until Keyword Succeeds    5s    1x
    ...    Should Be Equal As Integers    ${count}    1
    # Wait Until Element Is Visible    ${PESTAMP_REQUEST_LOCAL}    8s
    # Click Element    ${PESTAMP_REQUEST_LOCAL}
    ${NAMESECc}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    # Sleep    2s
    # Pause Execution
    Wait Until Element Is Visible    ${PESTAMP_DETAILS_PAGE}
    Click Element    ${PESTAMP_DETAILS_PAGE}
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${LCOMPANY_NAME1}    3s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}    Get Text    ${LCOMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Irctc
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}    Get Text    ${PESTAMP_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Loyce Hermann
    ELSE
        ${CLIENT_NAME}    Set Variable    //p[normalize-space()='Plexus Super Admin']
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Plexus Super Admin
    END
    IF    "${company_ver}"=="RES"
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Structural
    ELSE
        ${STAMPING_TYPE}    Set Variable    //p[normalize-space(.)='Electrical']
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Electrical
    END
    ${text}    Get Text    ${HARD_COPIES}
    Should Be Equal    ${text}    N/A
    # ${text}=    Get Text    ${HARD_COPIES}
    # Should Be Equal    ${text}    NA
    ${text}    Get Text    ${SHIPPING_ADDRESS1}
    Should Be Equal    ${text}    N/A
    ${text}    Get Text    ${PHONE_NUMBER1}
    Should Be Equal    ${text}    N/A
    IF    "${c_port}"=="ROOF"
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Roof
    ELSE IF    '${c_port}'=='BOTH'
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Both']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal As Strings    ${MOUNTING_TYPE1}    Both
    ELSE
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Carport']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    7s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Carport
    END
    IF    "${property}"=="RESI"
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Residential
    ELSE
        ${PROPERTY_TYPE}    Set Variable    //p[normalize-space()='Commercial']
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Commercial
    END
    IF    "${PE_STATUSS}"=="CLIENT"
        Wait Until Element Is Visible    ${STATUS}    3s
        ${STATUS}    Get Text    ${STATUS}
        Should Be Equal    ${STATUS}    Unassigned
    ELSE
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Accepted']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Accepted']
        Should Be Equal    ${STATUS}    Accepted
    END
    IF    "${job_type}"=="PV"
        Wait Until Element Is Visible    ${JOB_TYPELOC}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPELOC}
        Should Be Equal    ${JOB_TYPE1}    Pv    ignore_case=True
    ELSE
        ${JOB_TYPE}    Set Variable    //p[normalize-space()='Battery']
        Wait Until Element Is Visible    ${JOB_TYPE}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPE}
        Should Be Equal    ${JOB_TYPE1}    Battery
    END

Verify that PE stamp Payment should be successfully Deducted
    Scroll Element Into View    ${ORDERS_TRANSACTION}
    Wait Until Element Is Visible    ${ORDERS_TRANSACTION}
    Click Element    ${ORDERS_TRANSACTION}
    Wait Until Element Is Visible    ${ORDER_LOCAL_SEARCH}    5s
    Click Element    ${ORDER_LOCAL_SEARCH}
    Sleep    3s
    Input Text    ${ORDER_LOCAL_SEARCH}    ${random_fullname}
    Sleep    5s
    Wait Until Element Is Visible    ${LSERVICES_ORDER}    5s
    ${LSERVICES_ORDER}    Get Text    ${LSERVICES_ORDER}
    Should Be Equal    ${LSERVICES_ORDER}    PE Stamp
    ${SERVICES_ORDER}    Get Text    ${REQUEST_NAME_ORDER}
    Should Be Equal    ${SERVICES_ORDER}    ${random_fullname}    ignore_case=True
    Wait Until Element Is Visible    ${REQUEST_AMOUNT}    5s

    Wait Until Element Is Visible    ${PAYMENT_STATUS}
    ${text}    Get Text    ${PAYMENT_STATUS}
    Should Be Equal    ${text}    Succeeded
    ${text}    Get Text    ${REMAINING_AMOUNT}
    Should Not Be Equal    ${text}    $00.00
    ${orderdate}    Get Current Date
    # ${DATEST}    Get Text    ${ORDER_DATE}
    # Should Be Equal    ${DATEST}    ${orderdate}

verify that new request should be displayed in the listing page under 'In Stamping' section in PE stamp module
    [Arguments]
    ...    ${company_name}=RES
    ...    ${c_port}=ROOF
    ...    ${property}=RESI
    ...    ${job_type}=PV
    ...    ${company_ver}=RES
    ...    ${PE_STATUSS}='CLIENT'
    # Pause Execution
    Wait Until Element Is Visible    ${PEStamp_MENU}
    Click Element    ${PEStamp_MENU}
    Wait Until Element Is Visible    ${IN_STAMPING_TAB}    5s
    Click Element    ${IN_STAMPING_TAB}
    Sleep    3S
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Sleep    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Sleep    5s
    # Click Element    ${NAMESEC1}
    Wait Until Element Is Visible    ${CHECKBOX_LOC}    2s
    Click Element    ${CHECKBOX_LOC}
    Wait Until Element Is Visible    ${REQUEST_COUNT}    2s
    ${raw}    Get Text    ${REQUEST_COUNT}
    ${count}    Convert To Integer    ${raw}
    Wait Until Keyword Succeeds    5s    1x
    ...    Should Be Equal As Integers    ${count}    1
    # Wait Until Element Is Visible    ${PESTAMP_REQUEST_LOCAL}    8s
    # Click Element    ${PESTAMP_REQUEST_LOCAL}
    ${NAMESECc}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    # Sleep    2s
    Wait Until Element Is Visible    ${PESTAMP_DETAILS_PAGE}
    Click Element    ${PESTAMP_DETAILS_PAGE}
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${LCOMPANY_NAME1}    3s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}    Get Text    ${LCOMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Irctc
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}    Get Text    ${PESTAMP_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Loyce Hermann
    ELSE
        ${CLIENT_NAME}    Set Variable    //p[normalize-space()='Plexus Super Admin']
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Plexus Super Admin
    END
    IF    "${company_ver}"=="RES"
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Structural
    ELSE
        ${STAMPING_TYPE}    Set Variable    //p[normalize-space(.)='Electrical']
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Electrical
    END
    ${text}    Get Text    ${HARD_COPIES}
    Should Be Equal    ${text}    N/A
    # ${text}=    Get Text    ${HARD_COPIES}
    # Should Be Equal    ${text}    NA
    ${text}    Get Text    ${SHIPPING_ADDRESS1}
    Should Be Equal    ${text}    N/A
    ${text}    Get Text    ${PHONE_NUMBER1}
    Should Be Equal    ${text}    N/A
    IF    "${c_port}"=="ROOF"
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Roof']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Roof
    ELSE IF    '${c_port}'=='BOTH'
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Both']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal As Strings    ${MOUNTING_TYPE1}    Both
    ELSE
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Carport']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    7s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Carport
    END
    IF    "${property}"=="RESI"
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Residential
    ELSE
        ${PROPERTY_TYPE}    Set Variable    //p[normalize-space()='Commercial']
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Commercial
    END
    IF    "${PE_STATUSS}"=="CLIENT"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Waiting For Acceptance']    3s
        ${STATUS1}    Get Text    xpath=//p[normalize-space()='Waiting For Acceptance']
        Should Be Equal    ${STATUS1}    Waiting For Acceptance
    ELSE
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Accepted']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Accepted']
        Should Be Equal    ${STATUS}    Accepted
    END
    IF    "${job_type}"=="PV"
        Wait Until Element Is Visible    ${JOB_TYPELOC}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPELOC}
        Should Be Equal    ${JOB_TYPE1}    Pv    ignore_case=True
    ELSE
        ${JOB_TYPE}    Set Variable    //p[normalize-space()='Battery']
        Wait Until Element Is Visible    ${JOB_TYPE}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPE}
        Should Be Equal    ${JOB_TYPE1}    Battery
    END

user verify that PE Stamp request details and accepted by wattmonk admin
    [Arguments]
    ...    ${company_name}=RES
    ...    ${c_port}=ROOF
    ...    ${property}=RESI
    ...    ${job_type}=PV
    ...    ${company_ver}=RES
    ...    ${PE_STATUSS}='CLIENT'

    Sleep    3S
    And The user opens the wattmonk url    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And User Navigates To The Pestamp Module    ${WMADMIN}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${LCOMPANY_NAME1}    3s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}    Get Text    ${LCOMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Irctc
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}    Get Text    ${PESTAMP_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Loyce Hermann
    ELSE
        ${CLIENT_NAME}    Set Variable    //p[normalize-space()='Plexus Super Admin']
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Plexus Super Admin
    END
    IF    "${company_ver}"=="RES"
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Structural
    ELSE
        ${STAMPING_TYPE}    Set Variable    //p[normalize-space(.)='Electrical']
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Electrical
    END
     ${text}    Get Text    ${HARD_COPIES}
     Should Be True    '${text}' in ['NA', 'N/A']
    # ${text}=    Get Text    ${HARD_COPIES}
    # Should Be Equal    ${text}    NA
    ${text}    Get Text    ${SHIPPING_ADDRESS1}
    Should Be True    '${text}' in ['NA', 'N/A']
    ${text}    Get Text    ${PHONE_NUMBER1}
    Should Be True    '${text}' in ['NA', 'N/A']

    IF    "${c_port}"=="ROOF"
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Roof
    ELSE IF    '${c_port}'=='BOTH'
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Both']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal As Strings    ${MOUNTING_TYPE1}    Both
    ELSE
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Carport']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    7s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Carport
    END
    IF    "${property}"=="RESI"
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Residential
    ELSE
        ${PROPERTY_TYPE}    Set Variable    //p[normalize-space()='Commercial']
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Commercial
    END
    IF    "${PE_STATUSS}"=="CLIENT"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Waiting For Acceptance']    3s
        ${STATUS1}    Get Text    xpath=//p[normalize-space()='Waiting For Acceptance']
        Should Be Equal    ${STATUS1}    Waiting For Acceptance
    ELSE IF    "${PE_STATUSS}"=="PENDING"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Pending']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Pending']
        Should Be Equal    ${STATUS}    Pending
    ELSE
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Accepted']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Accepted']
        Should Be Equal    ${STATUS}    Accepted
    END

    IF    "${job_type}"=="PV"
        Wait Until Element Is Visible    ${JOB_TYPELOC}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPELOC}
        Should Be Equal    ${JOB_TYPE1}    Pv    ignore_case=True
    ELSE
        ${JOB_TYPE}    Set Variable    //p[normalize-space()='Battery']
        Wait Until Element Is Visible    ${JOB_TYPE}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPE}
        Should Be Equal    ${JOB_TYPE1}    Battery
    END
    Wait Until Element Is Visible    ${ACCEPT_BUTTONLOC}    5s
    Sleep    4s
    Click Element    ${ACCEPT_BUTTONLOC}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    2s
     Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    Sleep    5s
    Wait Until Element Is Visible    ${ASSIGN_PE}
    Click Element    ${ASSIGN_PE}
    Sleep    2s
    Wait Until Element Is Visible    ${PE_SEARCH}
    Click Element    ${PE_SEARCH}
    Sleep    2s
    Input Text    ${PE_SEARCH}    PE Super Admin
    Sleep    5s
    Wait Until Element Is Visible    ${PE_SEARCH}    15s
    Click Element    ${PE_NAME}
    Wait Until Element Is Visible    //div[@id="toast-container"]

user verify that PE Stamp request details page after every action
    [Arguments]
    ...    ${company_name}=RES
    ...    ${c_port}=ROOF
    ...    ${property}=RESI
    ...    ${job_type}=PV
    ...    ${company_ver}=RES
    ...    ${PE_STATUSS}='CLIENT'
    Sleep    3S
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    5s
    Click Element    ${NAMESEC}
    IF    "${company_name}"=="RES"
     ${COMPANY_NAME1}    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Irctc")]
        Wait Until Element Is Visible    ${LCOMPANY_NAME1}    5s
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name2S
        ${COMPANY_NAME2}    Get Text    ${LCOMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Irctc
        # Pause Execution
    ELSE
        # ${company_namev}    Replace String    ${COMPANY_NAME1}    company_name
        ${COMPANY_NAME1}    Set Variable    //mat-tab-body//div//p[contains(normalize-space(.),"Plexus Posp")]
        Wait Until Element Is Visible    ${COMPANY_NAME1}    3s
        ${COMPANY_NAME2}    Get Text    ${COMPANY_NAME1}
        Should Be Equal    ${COMPANY_NAME2}    Plexus Posp
    END
    ${text}    Get Text    ${PESTAMP_ADDRESS}
    Should Be Equal    ${text}    1122 King Rd, Moscow, ID 83843, USA
    IF    "${company_name}"=="RES"
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Loyce Hermann
    ELSE
        ${CLIENT_NAME}    Set Variable    //p[normalize-space()='Plexus Super Admin']
        Wait Until Element Is Visible    ${CLIENT_NAME}    3s
        ${CLIENT_NAME1}    Get Text    ${CLIENT_NAME}
        Should Be Equal    ${CLIENT_NAME1}    Plexus Super Admin
    END
    IF    "${company_ver}"=="RES"
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Structural
    ELSE
        ${STAMPING_TYPE}    Set Variable    //p[normalize-space(.)='Electrical']
        Wait Until Element Is Visible    ${STAMPING_TYPE}    3s
        ${STAMPING_TYPE1}    Get Text    ${STAMPING_TYPE}
        Should Be Equal    ${STAMPING_TYPE1}    Electrical
    END
    ${text}    Get Text    ${HARD_COPIES}
    Should Be Equal    ${text}    NA
    # ${text}=    Get Text    ${HARD_COPIES}
    # Should Be Equal    ${text}    NA
    ${text}    Get Text    ${SHIPPING_ADDRESS1}
    Should Be Equal    ${text}    NA
    ${text}    Get Text    ${PHONE_NUMBER1}
    Should Be Equal    ${text}    NA

    IF    "${c_port}"=="ROOF"
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Roof
    ELSE IF    '${c_port}'=='BOTH'
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Both']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    3s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal As Strings    ${MOUNTING_TYPE1}    Both
    ELSE
        ${MOUNTING_TYPE}    Set Variable    //p[normalize-space()='Carport']
        Wait Until Element Is Visible    ${MOUNTING_TYPE}    7s
        ${MOUNTING_TYPE1}    Get Text    ${MOUNTING_TYPE}
        Should Be Equal    ${MOUNTING_TYPE1}    Carport
    END
    IF    "${property}"=="RESI"
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Residential
    ELSE
        ${PROPERTY_TYPE}    Set Variable    //p[normalize-space()='Commercial']
        Wait Until Element Is Visible    ${PROPERTY_TYPE}    3s
        ${PROPERTY_TYPE1}    Get Text    ${PROPERTY_TYPE}
        Should Be Equal    ${PROPERTY_TYPE1}    Commercial
    END
    IF    "${PE_STATUSS}"=="CLIENT"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Waiting For Acceptance']    3s
        ${STATUS1}    Get Text    xpath=//p[normalize-space()='Waiting For Acceptance']
        Should Be Equal    ${STATUS1}    Waiting For Acceptance
    ELSE IF    "${PE_STATUSS}"=="PENDING"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Pending']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Pending']
        Should Be Equal    ${STATUS}    Pending
    ELSE IF    "${PE_STATUSS}"=="DELIVERED"
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Delivered']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Delivered']
        Should Be Equal    ${STATUS}    Delivered
    ELSE
        Wait Until Element Is Visible    xpath=//p[normalize-space()='Accepted']    3s
        ${STATUS}    Get Text    xpath=//p[normalize-space()='Accepted']
        Should Be Equal    ${STATUS}    Accepted
    END

    IF    "${job_type}"=="PV"
        Wait Until Element Is Visible    ${JOB_TYPELOC}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPELOC}
        Should Be Equal    ${JOB_TYPE1}    Pv    ignore_case=True
    ELSE
        ${JOB_TYPE}    Set Variable    //p[normalize-space()='Battery']
        Wait Until Element Is Visible    ${JOB_TYPE}    3s
        ${JOB_TYPE1}    Get Text    ${JOB_TYPE}
        Should Be Equal    ${JOB_TYPE1}    Battery
    END

user search a request for local search
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Sleep    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}    
    Sleep    3s
    Wait Until Element Is Visible    ${NAMESEC1}    8s

Verify that PE Super admin request should be assign to PE Engineer
    The user opens the wattmonk URL    %{WM.PESADMIN}    %{WM.PESADMIN.PSW}
    User Navigates To The Pestamp Module    WM
    user search a request for local search
    Wait Until Element Is Visible    ${PESTAMP_REQUEST_LOCAL}    5s
    Click Element    ${PESTAMP_REQUEST_LOCAL}
    Wait Until Element Is Visible    ${PE_ENGINEER_SEARCH}    5s
    Input Text    ${PE_ENGINEER_SEARCH}    Speed Test Structural 01
    Sleep    3s
    Wait Until Element Is Visible    ${PE_ENGINEER_SEARCH}    5s
    Sleep    5s
    Click Element    ${PE_ENGINEER_ASSIGN}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    5s
    # Wait Until Element Is Visible    ${USER_PROFILE}    3s
    # Click Element    ${USER_PROFILE}
    # Wait Until Element Is Visible    ${SIGN_OUT}    3s
    # Click Element    ${SIGN_OUT}
    The user opens the wattmonk URL    %{WM.PE.STRUCTURAL.ENGG}    %{WM.PE.STRUCTURAL.ENGG.PSW}
    Sleep    2s
    user search a request for local search
    Sleep    2s
    Wait Until Element Is Visible    ${PESTAMP_DETAILS_PAGE}
    Click Element    ${PESTAMP_DETAILS_PAGE}
    Sleep    2s
    Choose File    ${UPLOAD_STAMPFILE}    ${PDF_FILE_PATH}
    Sleep    2s
    #Pause Execution
   # Wait Until Element Is Visible    ${PESTAMP_CHECKBOX}
    #Click Element    ${PESTAMP_CHECKBOX}
    #Pause Execution
    Click Element    ${COMMENTS2}
    Input Password    ${COMMENTS2}    Stampfileattached    
    Sleep    2s
    Click Element    ${STAMPFILE_SUBMIT}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    User Navigates To The Pestamp Module    ${POSTCL}
    user verify that PE Stamp request details page after every action    RES    ROOF    RESI    PV    RES    DELIVERED
    Wait Until Element Is Visible    ${CLOSEBUTTON_DETAILSPAGE}
    Click Element    ${CLOSEBUTTON_DETAILSPAGE}
    Wait Until Element Is Visible    ${GLOBAL_CLOSE}
    Click Element    ${GLOBAL_CLOSE}
Raise PIL request from delivered sction
    #user search a request for local search and make payment
    #user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
    #Verify that PE Super admin request should be assign to PE Engineer

    Wait Until Element Is Visible    ${Delivered_SECTION}
    Click Element    ${Delivered_SECTION}
    Sleep    5s
    user search a request for local search

    Sleep    5s
    Wait Until Element Is Enabled    ${RAISE_PIL}
    Click Element    ${RAISE_PIL}
    Sleep    5s
    Click Element    ${PERMIT_NUMBER}
    Input Text    ${PERMIT_NUMBER}    FWJHUY53675837
    Sleep    3s
    Choose File    ${STAMP_DESIGN}    ${PDF_FILE_PATH}
    Sleep    2s
    Choose File    ${INSTALLATION_PHOTOS}    ${PDF_FILE_PATH}
    Sleep    3s
    Set Text On Element Via UI    speedtesting    ${COMMENTS}
    Sleep    3s
    Click Button    ${PIL_SUBMIT}
    Sleep    3s
    Wait Until Element Is Visible    ${LOCAL_PAYMENT_CONFIRM}    5s
    Click Button    ${LOCAL_PAYMENT_CONFIRM}
    Sleep    5s
    #Wait Until Element Is Visible    //div[@id="toast-container"]    15s

Raise Pto request from delivered sction
    #user search a request for local search and make payment
    #user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
    #Verify that PE Super admin request should be assign to PE Engineer

    Wait Until Element Is Visible    ${Delivered_SECTION}
    Click Element    ${Delivered_SECTION}
    Sleep    5s
    user search a request for local search
    Sleep    5s
    Wait Until Element Is Enabled    ${RAISE_PTO}
    Click Element    ${RAISE_PTO}
    Sleep    5s
    Click Element    ${UTILITY_COMPANY}
    
    Wait Until Element Is Visible    //span[contains(text(),"Avista Power")]    timeout=10s
    Click Element    //span[contains(text(),"Avista Power")]
    Click Element    ${ONE_YEAR_PRODUCTION}
    Input Text    ${ONE_YEAR_PRODUCTION}    237
    Sleep    3s
    Click Element    ${THREE_YEAR_PRODUCTION}
    Input Text    ${THREE_YEAR_PRODUCTION}    1237
    Sleep    3s
    Input Text    ${PTO_PHONE}    9785412565
    Choose File    ${SYSTEM_DESIGN_ATTACHMENT}    ${PDF_FILE_PATH}
    Sleep    2s
    Choose File    ${UTILITY_BILL}    ${PDF_FILE_PATH}
    Sleep    3s
    Choose File    ${HOME_OWNER_AATTACHEMNT}    ${PDF_FILE_PATH}
    Set Text On Element Via UI   speedtesting     ${PTO_RAISE_COMMENT}
    Sleep    3s
    Click Button    ${SUBMIT_PAY}
    Sleep    2s
    Wait Until Keyword Succeeds    20x    2s    Wait Until Element Is Visible    ${PTO_CONFIRM}
    Sleep    2s
    Click Element    ${PTO_CONFIRM}
    Sleep    2s
    Wait Until Element Is Visible    //div[@id="toast-container"]    10s

User create PE Stamp request and mark priority check box

    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${random_fullname}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Sleep    3s
    Click Element    ${NAMESEC1}
    Wait Until Element Is Visible    ${EDIT_PESTAMP}    3s
    Click Element    ${EDIT_PESTAMP}
    Sleep    3s
    Click Element    ${INPUT_NAME1}
    ${text}    Get Element Attribute    ${INPUT_NAME1}    value
    WHILE    '${text}' != ''
        ${text}    Get Element Attribute    ${INPUT_NAME1}    value
        Press Keys    ${INPUT_NAME1}    BACKSPACE
    END
    Sleep    2s
    ${random_fullname1}    Generate Prefixed Full Name
    Input Text    ${INPUT_NAME1}    ${random_fullname1}
    Click Element    ${INPUT_EMAIL1}
    ${text}    Get Element Attribute    ${INPUT_EMAIL1}    value
    WHILE    '${text}' != ''
        ${text}    Get Element Attribute    ${INPUT_EMAIL1}    value
        Press Keys    ${INPUT_EMAIL1}    BACKSPACE
    END
    Sleep    2s
    ${Random_email1}    Get Random Email
    Input Text    ${INPUT_EMAIL1}    ${Random_email1}
    Sleep    2s
    Click Element    ${JOB_TYPE_BATTERY}
    Sleep    5s
    Wait Until Element Is Visible    ${PRIORITY_CHECKBOX}
    Click Element    ${PRIORITY_CHECKBOX}
    Click Element    ${UPDATE_PESTAMP_FORM}
    Sleep    2s
    Wait Until Element Is Visible    ${LOCAL_ASSIGN}    5s
    Click Element    ${LOCAL_ASSIGN}
    Input Text    ${LOCAL_ASSIGN}    ${Random_email1}
    ${NAMESEC1}    Replace String    ${NAMESEC1}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC1}    8s
    Click Element    ${PESTAMP_REQUEST_LOCAL}
    Wait Until Element Is Visible    ${LOCAL_PAYMENT_CONFIRM}    10s
    Sleep    2s
    Click Element    ${LOCAL_PAYMENT_CONFIRM}
    Wait Until Element Is Visible    //div[@id="toast-container"]

Raise Restamp request of Pestamp delivered request sction
    Wait Until Element Is Visible    ${Delivered_SECTION}
    Click Element    ${Delivered_SECTION}
    Sleep    5s
    user search a request for local search
    Sleep    5s
    Wait Until Element Is Visible    ${RESTAMP_BUTTON}
    Click Element    ${RESTAMP_BUTTON}
    Sleep    3s
    Choose File    ${RESTAMP_PLANSET_ATTACHMENT}    ${PDF_FILE_PATH}
    Sleep    3s
    Click Element    ${RESTAMP_COMMENTS}
    Input Text    ${RESTAMP_COMMENTS}    planset file uploaded
    Sleep    3s
    Click Element    ${UPDATE_RESTAMP_BUTTON} 
    Sleep    5s
User should be Hold and unhold pestamp request of PE Stamp
    And The user opens the wattmonk url    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And User Navigates To The Pestamp Module    ${WMADMIN}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    Sleep    3s
    Wait Until Element Is Visible    ${ON_HOLD}
    Click Element    ${ON_HOLD}
    Click Element    ${HOLD_UNHOLD_REASON}
    Input Text    ${HOLD_UNHOLD_REASON}    testing hold functionality
    Sleep    3s
    Choose File    ${HOLD_ATTACHMENT1}    ${PDF_FILE_PATH}
    Sleep    2s
    Wait Until Element Is Visible    ${HOLD_SUBMIT}
    Click Element    ${HOLD_SUBMIT}
    Sleep    5s
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    Sleep    3s
    Wait Until Element Is Visible    ${UNHOLD_BUTTON1}
    Click Element    ${UNHOLD_BUTTON1}
    Click Element    ${HOLD_UNHOLD_REASON}
    Input Text    ${HOLD_UNHOLD_REASON}    testing hold functionality
    Sleep    3s
    Choose File    ${HOLD_ATTACHMENT1}    ${PDF_FILE_PATH}
    Sleep    2s
    Click Element    ${UNHOLD_SUBMIT}
    Sleep    5s
    Click Element    ${NAMESEC}
    Sleep    5s
    Wait Until Element Is Visible    //button[@id="btn_pestamp_accept"]
    Click Element    //button[@id="btn_pestamp_accept"]
    Sleep    5s
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAMESEC}    Replace String    ${NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAMESEC}    8s
    Sleep    3s
    Click Element    ${NAMESEC}
    Wait Until Element Is Visible    ${ASSIGN_PE}
    Click Element    ${ASSIGN_PE}
    Sleep    2s
    Wait Until Element Is Visible    ${PE_SEARCH}
    Click Element    ${PE_SEARCH}
    Sleep    2s
    Input Text    ${PE_SEARCH}    PE Super Admin
    Sleep    5s
    Wait Until Element Is Visible    ${PE_SEARCH}    15s
    Click Element    ${PE_NAME}
    Wait Until Element Is Visible    //div[@id="toast-container"]


    

          



    