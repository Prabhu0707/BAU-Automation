*** Settings ***
Library     Dialogs
Resource    ../../../resources/resourceFiles/global.resource

*** Variables ***
${PDF_FILE_PATH}                    ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf
${WMADMIN}                          wattmonkadmin
${PRECL}                            prepaidclient
${POSTCL}                           postpaidclient
#Locators
${PTO_MODULE}                       //div[@id="pto"]
${UTILITY_COMPANY}                  //*[@id='input_pto_form_utilityCompany']
${ONE_YEAR_PRODUCTION}              //input[@id='input_pto_form_oneyearProduction']
${THREE_YEAR_PRODUCTION}            //input[@id='input_pto_form_threeyearProduction']
${PTO_PHONE}                        //input[@id="input_pto_form_phone"]
${SYSTEM_DESIGN_ATTACHMENT}         //input[@id='systemdesignid']
${UTILITY_BILL}                     //input[@id="utilitybillsid"]
${HOME_OWNER_AATTACHEMNT}           //input[@id="homeownerid"]
${PTO_RAISE_COMMENT}                //textarea[@id="textarea_assessmentform_prelim_comment"]
${SUBMIT_PAY}                       //button[@id='pil_submit']
${HOME_OWNER_NAME1}                 //input[@id="input_pto_form_name"]
${HOME_OWNER_ADDRESS1}              //input[@id="input_address"]
${HOMEOWNER_EMAIL}                  //input[@id="input_email_pto"]
${PTO_ADD_FORM}                     //button[@id="btn_design_list_openSiteAssessment"]
${PTO_CONFIRM}                      //*[@id='_itConfirm']
${SYSTEM_DESIGN_ATTACHMENT}         //input[@id='systemdesignid']
${UTILITY_BILL}                     //input[@id="utilitybillsid"]
${CANCEL_PAYMENT_PTO}                  //button[@id="_itCancel"]
${Submit_PERMIT_LOC}                //button[contains(@class,'mat-button-base')][.//span[normalize-space(.)='Submit']]
${COMPANY_LOC}                      //span[text()="Please select the company."]
${COMPANY_VAL_LOC}                  //mat-option//span[normalize-space(.)="Plexus Posp"]
${PTO_LOCAL_SEARCH}                 //input[@id="input_pto_listing_searchInputControl"]
${EDIT_PTO}                         //button[@id="btn_masterdetailpage_prelim_onEditClick"]
${EDIT_PTO_CONFIRM_BUTTON}          //button[@id="pil_submit"]
${PTO_ASSIGN_BUTTON}                //button[@id="btn_listing_pto_assign"]
${ACCEPT_PTO_REQUEST}               //button[@id="btn_listing_pto_accept"]
${PTO_OPERATOR_ASSIGN}              //button[@id="assignDesign"]
${PTO_OPERATOR_SEARCH}              //input[@id="input_prelim_form_searchInputControl"]
${OPERATOR_ACCEPT_BUTTON}           //button[@id="btn_listing_ptoopertor_accept"]
${MOVE_IN_INPROGRESS}               //button[@id="btn_listing_ptoopertor_inprogress"]
${INTERCONNECTION_INPROGRESS_TAB}   //div[@id="Interconnection Inprogress"]
${CASE_NUMBER}                      //input[@id="detail_pto_casenumber"]
${INTERCONNECTION_FILE}             //input[@id="pto_interconnectionid"]
${OPERATOR_COMMENT}                 //div//textarea[@id="txtarea_masterdetailpage_comments"]
${INTERCONNECTION_COMPLETE}         //button[@id="detail_pto_interconnectionComplete"]
${INTERCONNECTION_COMPLETE_TAB}     //div[@id="Interconnection Completed"]
${SEND_PTO_BUTTON}                  //button[@id="btn_design_pto_assign"]
${SUBMIT_PTO_BUTTON}                //span[normalize-space(text())='Submit']
${PTO_INPROGRESS_TAB}               //div[@id="PTO Inprogress"]
${PTO_FILE}                         //input[@id="pto_ptofileid"]
${PTO_COMPLETE}                     //button[@id="detail_pto_ptoComplete"]






*** Keywords ***

User Navigates To The PTO Module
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
        ...    Click Element    ${PTO_MODULE}
    END
       # Wait Until Element Is Visible    ${PERMITTING_MODULE}    timeout=5s
    Scroll Element Into View    ${PTO_MODULE}
    Click Element    ${PTO_MODULE} 

User create a new PTO request
  [Arguments]    ${PTO_CONFIRM}=PRE    ${COMPANYNAME}=${True}    
  ${random_fullname}=    Generate Prefixed Full Name
    ${Random_email}=    Get Random Email
    ${Random_mobileno}=    Generate Random Mobile Number
    Set Test Variable    ${random_fullname}
    Sleep    5s
    Wait Until Element Is Visible    ${PTO_ADD_FORM}    timeout=10s
    Click Element    ${PTO_ADD_FORM}
    Input Text    ${HOME_OWNER_NAME1}    ${random_fullname}    timeout=5s
    Sleep    10s
    Input Text    ${HOME_OWNER_ADDRESS1}    1122 King Rd
    Sleep    5s
    Press Keys    ${HOME_OWNER_ADDRESS1}    ARROW_DOWN
    Sleep    5s
    Press Keys    ${HOME_OWNER_ADDRESS1}    ENTER
    Sleep    5s
    Set Text On Element Via UI    ${Random_email}    ${HOMEOWNER_EMAIL}
    Sleep    5s
    Click Element    ${UTILITY_COMPANY}
    Sleep    2s
    Wait Until Element Is Visible    //span[contains(text(),"Avista Power")]
    Sleep    5s
    Click Element    //mat-option[.//span[contains(text(),"Avista Power")]]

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
    IF    '${PTO_CONFIRM}'=='PRE'
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${SUBMIT_PAY}
        Wait Until Keyword Succeeds    10s    1x
        ...    Click Element    ${PTO_CONFIRM}
    ELSE IF    '${PTO_CONFIRM}'=='POST'
        Click Element    ${PTO_CONFIRM}
    ELSE IF    '${PTO_CONFIRM}'=='CANCEL'
        Click Element    ${SUBMIT_PAY}
        Sleep    5s
        Wait Until Keyword Succeeds    30x    2s    Wait Until Element Is Visible    ${CANCEL_PAYMENT_PTO}    5s
        Click Element    ${CANCEL_PAYMENT_PTO}
        
    ELSE
        IF    '${COMPANYNAME}'=='${True}'
            Click Element    ${COMPANY_LOC}
            Scroll Element Into View    ${COMPANY_VAL_LOC}
            Click Element    ${COMPANY_VAL_LOC}
            Click Button    ${Submit_PERMIT_LOC}
        END
        
    END

User edit the pto request from details page    
    Sleep    4s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PTO_LOCAL_SEARCH}    5s   
    Click Element    ${PTO_LOCAL_SEARCH}
    Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
    # ${REQUEST_NAME}    Replace String    ${HOME_OWNERS_NAME}    random_name    ${random_fullname}
    # ${REQUEST_NAME}    Replace String    ${REQUEST_NAME}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${REQUEST_NAME}
    Click Element    ${REQUEST_NAME}
    Wait Until Element Is Visible    ${EDIT_PTO}    3s
    Click Element    ${EDIT_PTO}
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
    Click Element    ${HOMEOWNER_EMAIL}
    ${text}=    Get Element Attribute    ${HOMEOWNER_EMAIL}    value
    WHILE    '${text}' != ''
        ${text}=    Get Element Attribute    ${HOMEOWNER_EMAIL}    value
        Press Keys    ${HOMEOWNER_EMAIL}    BACKSPACE
    END
    Sleep    2s
    ${Random_email1}=    Get Random Email
    Input Text    ${HOMEOWNER_EMAIL}    ${Random_email1}
    Sleep    2s
    Wait Until Element Is Visible    ${EDIT_PTO_CONFIRM_BUTTON}
    Click Element    ${EDIT_PTO_CONFIRM_BUTTON}
    Wait Until Element Is Visible    //div[@id="toast-container"]

Confirm payment through local search
    Sleep    4s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PTO_LOCAL_SEARCH}    5s   
    Click Element    ${PTO_LOCAL_SEARCH}
    Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${PTO_ASSIGN_BUTTON}
    Click Element    ${PTO_ASSIGN_BUTTON}
    Wait Until Element Is Visible    ${PTO_CONFIRM}    5s
    Sleep    5s
    Click Element    ${PTO_CONFIRM}
    Sleep    3S
    #Wait Until Element Is Visible    //div[@id="toast-container"]
user accept and assign PTO request to operator by admin
    The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User Navigates To The PTO Module    ${WMADMIN}
    Sleep    4s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PTO_LOCAL_SEARCH}    5s   
    Click Element    ${PTO_LOCAL_SEARCH}
    Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
    
    Wait Until Element Is Visible    ${ACCEPT_PTO_REQUEST}    3s
    Click Element    ${ACCEPT_PTO_REQUEST}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    5s
    Wait Until Element Is Visible    ${PTO_ASSIGN_BUTTON}    3s
    Click Element    ${PTO_ASSIGN_BUTTON}
    Sleep    2s
    
    Wait Until Element Is Enabled    ${PTO_OPERATOR_SEARCH}    2s
    Sleep    3s
    Input Text    ${PTO_OPERATOR_SEARCH}    Wattmonk New Operator
    Sleep    2s
    Wait Until Element Is Enabled    ${PTO_OPERATOR_ASSIGN}     2s
    Click Element    ${PTO_OPERATOR_ASSIGN} 
    Sleep    2s
user accept pto request and move to inprogress section
  Sleep    5s
  The user opens the wattmonk URL    %{WM.INTERCONNECTIONOPERATOR}    %{WM.INTERCONNECTIONOPERATOR.PSW}
  Sleep    2s
  User Navigates To The PTO Module    ${WMADMIN}
  Sleep    3s
  Click Element    ${PTO_LOCAL_SEARCH}
  Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
  Sleep    5s
  Wait Until Element Is Visible    ${OPERATOR_ACCEPT_BUTTON}    3s
  Click Element    ${OPERATOR_ACCEPT_BUTTON}
  Wait Until Element Is Visible    //div[@id="toast-container"]
  Sleep    5s
  Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${MOVE_IN_INPROGRESS}    3s
  Click Element    ${MOVE_IN_INPROGRESS}
  Sleep    5s

user complete pto request from interconnection inprogress section
  Sleep    5s
  Wait Until Element Is Visible    ${INTERCONNECTION_INPROGRESS_TAB}    3s
  Click Element    ${INTERCONNECTION_INPROGRESS_TAB}
  Sleep    5s
  Click Element    ${PTO_LOCAL_SEARCH}
  Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
  Sleep    5s
  Wait Until Element Is Visible    //td[@id="list_pto_customerDetails"]    5s
  Click Element    //td[@id="list_pto_customerDetails"]
  Sleep    5s
  Click Element    ${CASE_NUMBER}
  Input Text    ${CASE_NUMBER}    567
  Sleep    3s
  Choose File    ${INTERCONNECTION_FILE}      ${PDF_FILE_PATH}
  Sleep    3s
  Click Element    ${OPERATOR_COMMENT}
  Input Text    ${OPERATOR_COMMENT}    fileUploaded
  Wait Until Element Is Visible    ${INTERCONNECTION_COMPLETE}    ${WAIT_TIMEOUT_2S}
  Click Element    ${INTERCONNECTION_COMPLETE}
user send for pto from interconnection operator completed
  
  Sleep    5s
  The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
  Sleep    10s
  User Navigates To The PTO Module    ${POSTCL}
  Sleep    10s
  Wait Until Element Is Visible    ${INTERCONNECTION_COMPLETE_TAB}    3s
  Click Element    ${INTERCONNECTION_COMPLETE_TAB}
  Sleep    3s
  Click Element    ${PTO_LOCAL_SEARCH}
  Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
  Sleep    8s
  Wait Until Element Is Visible    ${SEND_PTO_BUTTON}    5s
  Click Element    ${SEND_PTO_BUTTON}
  Sleep    5s
  Wait Until Element Is Visible    ${SUBMIT_PTO_BUTTON}    5s
  Click Element    ${SUBMIT_PTO_BUTTON}
user complete pto request from pto inprogress section
  Sleep    5s
  user send for pto from interconnection operator completed
  The user opens the wattmonk URL    %{WM.INTERCONNECTIONOPERATOR}    %{WM.INTERCONNECTIONOPERATOR.PSW}
  Sleep    2s
  User Navigates To The PTO Module    ${WMADMIN}
  Sleep    3s
  Wait Until Element Is Visible    ${PTO_INPROGRESS_TAB}    3s
  Click Element    ${PTO_INPROGRESS_TAB}
  Sleep    5S
  Click Element    ${PTO_LOCAL_SEARCH}
  Input Text    ${PTO_LOCAL_SEARCH}    ${random_fullname}
  Sleep    5s
  Wait Until Element Is Visible    //td[@id="list_pto_customerDetails"]    5s
  Click Element    //td[@id="list_pto_customerDetails"]
  Sleep    3s
  Choose File    ${PTO_FILE}      ${PDF_FILE_PATH}
  Sleep    3s
  Click Element    ${OPERATOR_COMMENT}
  Input Text    ${OPERATOR_COMMENT}    ptofileUploaded
  Sleep    5s
  Wait Until Element Is Visible    ${PTO_COMPLETE}   ${WAIT_TIMEOUT_2S}
  Click Element    ${PTO_COMPLETE}
  








    






           


         