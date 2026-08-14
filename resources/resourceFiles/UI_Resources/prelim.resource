*** Settings ***
Resource    base.resource


*** Variables ***
${PRECSA}                                       Prepaid_CL
${POSTCSA}                                      Postpaid_CL
${WSA}                                          Wattmonk_AD

${RESIDENTIAL}                                  Residential
${HOUSE}                                        House
${YES}                                          Yes
${ROOF}                                         Roof
${PITCH}                                        Pitch

${COMMERCIAL}                                   Commercial
${DETACHED}                                     Detached Building or Shop
${BOTH}                                         Both
${FLAT}                                         Flat
${GROUND TILT}                                  Ground Tilt

${GROUND}                                       Ground

${ARCHITECTURAL_FILE_UPLOAD}                    id=dropzone_assesment_form_attachment
${ARCHITECTURAL_FILE_PATH}                      ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf

# Site Assessment locators
${SPRELIM_MENU}                                 //div[@id='prelim' and contains(@class,'fuse-vertical-navigation-item')]
${SITE_ASSESSMENT_FORM}                         //button[@id='btn_design_list_openSiteAssessment']
${COMPANY_NAME_FIELD}                           //div/mat-select[@id='dynamicId']
${POST_COMPANY_SELECT}                          (//mat-option/span[text()=' Plexus Posp '])[1]
${SITE_NAME}                                    //input[@id='input_site_form_name']
${SITE_EMAIL}                                   //input[@id='input_email_proposal']
${SADDRESS}                                     //mat-form-field//input[@placeholder="Enter a location"]
${ANNUAL_CONSUMPTION_ELECTRICITY}               //input[@id='input_site_form_annualunits']
${SPROPERTY_RESIDENTIAL}                        //label[@for="rdbtn_site_form_residential-input"]
${RESIDENTIAL_HOUSE}                            //div/mat-radio-button[@id='rdbtn_site_form_house']
${RESIDENTIAL_CARPORT}                          //div/mat-radio-button[@id='rdbtn_site_form_carport']
${PROPERTY_COMMERCIAL}                          //div/mat-radio-button[@id='rdbtn_site_form_commercial']
${COMMERCIAL_DETACHED_BUILDING_OR_SHOP}         //div/mat-radio-button[@id='rdbtn_site_form_detached']
${COMMERCIAL_CARPORT}                           //div/mat-radio-button[@id='rdbtn_site_form_carport']
${NEW_CONSTRUCTION_YES}                         //div/mat-radio-button[@id='rdbtn_site_form_yes']
${NEW_CONSTRUCTION_NO}                          //div/mat-radio-button[@id='rdbtn_site_form_no']
${MODULE_MAKE_S}                                  //div/mat-select[@id='dropdown_site_form_modulemake']
${SELECT_MODULE_MAKE_S}                           (//mat-option[@class="mat-option mat-focus-indicator ng-star-inserted"])[2]
${MODULE_MODEL}                                 //div/mat-select[@id='input_permit_site_modulemodel']
${SELECT_MODULE_MODEL_S}                          //mat-option/span[text()='DNA-120-MF10-440W ']
${MODULE_COUNT_S}                                 //input[@id='input_permit_site_modulecount']
${INVERTER_MAKE_S}                                //div/mat-select[@id='input_permit_site_invertermake']
${SELECT_INVERTER_MAKE_S}                         //mat-option/span[text()='ENPHASE ']
${INVERTER_MODEL_S}                               //div/mat-select[@id='input_permit_site_invertermodel']
${SELECT_INVERTER_MODEL_S}                      //mat-option/span[text()=' IQ7-60-2-US (240V)']
${INVERTER_COUNT_S}                               //input[@id='input_permit_site_invertercount']
${+INVERTER}                                    //button[@id='btn_permit_site_add']
${-INVERTER}                                    //button[@id='btn_permit_site_remove']
${DELETE_INV_YES}                               //button[@id='btn_continue']
${DELETE_INV_NO}                                //button[@id='btn_discard']
${MOUNTING_ROOF}                                //div/mat-radio-button[@id='rdbtn_site_form_roof']
${ROOF_FLAT}                                    //div/mat-radio-button[@id='rdbtn_site_form_flat']
${ROOF_PITCH}                                   //div/mat-radio-button[@id='rdbtn_site_form_pitch']
${ROOF_BOTH}                                    //div/mat-radio-button[@id='rdbtn_site_form_both']
${MOUNTING_GROUND}                              //div/mat-radio-button[@id='rdbtn_site_form_ground']
${GROUND_TILT}                                  //input[@id='input_site_form_groundtype']
${MOUNTING_BOTH}                                //div/mat-radio-button[@id='rdbtn_site_form_bothtype']
${UPLOAD_ATTACHMENT_S}                            //input[@id='dropzone_assesment_form_attachment']
${SITE_COMMENTS}                                //div/textarea[@id='textarea_assessmentform_prelim_comment']
${SITE_SUBMIT_BUTTON}                           //button[@id='btn_assessmentform_prelim_submitToWattmonk']
${PAYMENT_CANCEL}                               //button[@id='_itCancel']
${PAYMENT_CONFIRM_1}                            //button[@id='_itConfirm']
${ASSESSMENT_LOCAL_SEARCH}                      //input[@id="input_design_prelim_listing_searchInputControl"]
${ASSESSMENT_ASSIGN_BUTTON}                     //button[@id="btn_design_prelim_assign"]
${ASSESSMENT_GLOBAL_SEARCH}                     (//button[contains(@class, 'mat-icon-button')]//*[name()='svg'])[2]
${ASSESSMENT_GLOBAL_SEARCH_INPUT}               //input[@id="searchinput"]
${ASSESSMENT_GLOBAL_ASSIGN}                     //button[@id='btn_design_prelim__assign']
${ASSESSMENT_NAMESEC1}                          //td[@id="list_design_prelim_jobDetails"]
${ASSESSMENT_EDIT_BUTTON}                       //button[@id="btn_masterdetailpage_prelim_onEditClick"]
${ASSESSMENT_ACCEPT}                            //button[@id="btn_prelim_list_accept"]
${ASSESSMENT_ASSIGN}                            //button[@id="btn_design_prelim_assign"]
${PRELIM_DESIGNER_SEARCH}                       //input[@id="input_prelim_form_searchInputControl"]
${ASSIGN_PRELIM_DESIGNER}                       //button[@id="assignDesign"]
${ASSESSMENT_DETAILS_PAGE}                      //td[@id="it_fetchdesignDetails"]
${DESIGNER_LOCAL_SEARCH}                        //input[@id="input_designerprelim_listing_searchInputControl"]
${ASSESSMENT_FILE_UPLOAD}                       //input[@id="dropzoneid_designerupload"]
${ASSESSMENT_COMMENT}                           //textarea[@id="txtarea_masterdetailpage_designer_prelimComments"]
${DESIGNER_SUBMIT}                              //button[@id="btn_masterdetailpage_designer_prelimSubmit"]
${DESIGN_COMPLETED_SECTION}                     //span[normalize-space()='Completed']
${ASSIGN_ANALYST}                               //button[@id="btn_design_prelim_Reassignreview"]
${ANALYST_SEARCH}                               //input[@id="input_prelim_form_searchInputControl"]
${ANALYST_LOCAL_SEARCH}                         //input[@id="input_analyst_search"]
${ANALYST_FILE_UPLOAD}                          //input[@id="dropzoneid_anaystupload"]  
${ANALYST_COMMENT}                              //textarea[@id="txtareaanalyst_masterdetailpage_comments"]
${ANALYST_PASS_BUTTON}                          //button[@id="btn_masterdetailpageanalyst_passed"]
${DELIVERED_BUTTON}                             //button[@id="designdelivery_submit"]
${DELIVERED_SECTION}                            //div[@id="Delivered"]
${REVISION_BUTTON_PRELIM}                       //div[@id="btn_design_prelim_revisiondialog"]
${REVISION_COMMENTS_PRELIM}                     //textarea[@id="input_prelim_revision_form_comment"]
${PRELIM_REVISION_SUBMIT}                       //button[@id="input_prelim_revision_form_onSubmit"]
${PRELIM_MORE_OPTIONS}                          //button[@id="btn_design_prelim_more"]
${HOLD_PRELIM_BUTTON}                           //button[@id="btn_design_prelim_opendeclineDesign"]
${HOLD_COMMENTS}                                //textarea[@id="input_prelim_unhold_comment"]
${HOLD_ATTACHMENT}                              //input[@id="dropzone_prelim_unholddialog"]
${HOLD_SUBMIT_BUTTON}                           //button[@id="btn_prelim_unhold_onSubmit"]
${UNHOLD_SECTION}                               //div[@id="On Hold"]
${UNHOLD_BUTTON}                                //button[@id="btn_prelim_list_opendeclineDesign"]





# Sales Proposal locators
${SALES_PROPOSAL_FORM}                          //button[@id="btn_design_list_openSalesProposal"]
${S_NAME}                                       //input[@id='input_sales_form_name']
${S_PROPERTY_RESIDENTIAL}                       //input[@name="projecttype" and @value="residential"]
${S_RESIDENTIAL_HOUSE}                          //input[@id='rdbtn_sales_form_house-input']
${S_RESIDENTIAL_CARPORT}                        //input[@id='rdbtn_sales_form_carport-input']
${S_PROPERTY_COMMERCIAL}                        //input[@id='rdbtn_sales_form_commericial-input']
${S_COMMERCIAL_DETACHED_BUILDING_OR_SHOP}       //input[@id='rdbtn_sales_form_detached-input']
${S_COMMERCIAL_CARPORT}                         //input[@id='rdbtn_sales_form_carport-input']
${S_NEW_CONSTRUCTION_YES}                       //input[@id='sales_yes-input']
${S_ARCHITECTURAL_FILE_UPLOAD}                  //input[@id='dropzone_proposal_form_architectural']
${S_NEW_CONSTRUCTION_NO}                        //input[@id='sales_no-input']
${S_MODULE_COUNT}                               //input[@id='input_permit_sales_modulecount']
${UTILITY_NAME}                                 //input[@id='input_sales_form_utilityname']
${UTILITY_NAME_SEARCH}                          //input[@placeholder="Enter utility name"]
${UTILITY_RATE}                                 //input[@id='input_sales_form_utilityrate']
${ANNUAL_UTILITY_RATE_ESCALATION}               //div/mat-select[@id='dropdown_sales_form_annualutility']
${ANY_INCENTIVES}                               //div/mat-select[@id='dropdown_sales_form_anyincentive']
${COST_SYSTEM_$/WATT}                           //input[@id='input_sales_form_costsystem']
${REPRESENTATIVE}                               //input[@id='input_sales_form_representative']
${S_MOUNTING_ROOF}                              //input[@id='rdbtn_sales_form_roof-input']
${S_ROOF_FLAT}                                  //input[@id='rdbtn_sales_form_flat-input']
${S_ROOF_PITCH}                                 //input[@id='rdbtn_sales_form_pitch-input']
${S_ROOF_BOTH}                                  //input[@id='rdbtn_sales_form_both-input']
${S_MOUNTING_GROUND}                            //input[@id='rdbtn_sales_form_ground-input']
${S_GROUND_TILT}                                //input[@id='input_sales_form_ground']
${S_MOUNTING_BOTH}                              //input[@id='rdbtn_sales_form_bothtype-input']
${S_UPLOAD_ATTACHMENT}                          //input[@id='dropzone_proposal_form_attachment']
${S_COMMENTS}                                   //div/textarea[@id='textarea_salesproposalform_prelim_comment']
${S_SUBMIT_BUTTON}                              //button[@id='btn_salesproposalform_prelim_submitToWattmonk']
${ASSESSMENT_NAMESEC}                                                //span[@class='mat-option-text']//p[normalize-space(.)="random_name"]

*** Keywords ***
# Hover Mouse On Billing
# [Tags]    robot:private
# Mouse Over    ${BILLING_LOC}
# Sleep    0.5s

User navigates to the sales proposal module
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
        ...    Click Element    ${SPRELIM_MENU}
    END
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${SPRELIM_MENU}
    Click Element    ${SPRELIM_MENU}
    Log    User successfully navigated to Prelim module

User create a new site assessment request
    [Arguments]
    ...    ${Navigate}=${False}
    ...    ${Property Type}=Residendial  
    ...    ${COMPANY_NAME}=${False}
    ...    ${PAYMENT_CONFIRM}=PRE
    
    ${Random_email}    Get Random Email
    ${random_fullname}    Generate Prefixed Full Name
    Set Test Variable    ${random_fullname}
    Wait Until Keyword Succeeds    10s    1x    Click Element    ${SITE_ASSESSMENT_FORM}
    Set Text On Element Via UI    ${random_fullname}    ${SITE_NAME}
    Set Text On Element Via UI    ${Random_email}    ${SITE_EMAIL}
    # Input Text    ${ADDRESS}    1122 King Rd
    # Sleep    5s
    Click Element    ${SADDRESS}
    Sleep    2s
    Input Text    ${SADDRESS}    7777
    Sleep    3s
    Press Keys    ${SADDRESS}    ARROW_DOWN
    Sleep    3s
    Press Keys    ${SADDRESS}    ENTER
    Input Text    ${ANNUAL_CONSUMPTION_ELECTRICITY}    45000
    IF    '${COMPANY_NAME}' == '${True}'
        Wait Until Element Is Visible    ${COMPANY_NAME_FIELD}    5S
        Click Element    ${COMPANY_NAME_FIELD}
        Wait Until Element Is Visible    ${POST_COMPANY_SELECT}    timeout=5s
        Click Element    ${POST_COMPANY_SELECT}
    END
    
    Click Element    ${MODULE_MAKE_S}
    Scroll Element Into View    ${SELECT_MODULE_MAKE_S}
    Click Element    ${SELECT_MODULE_MAKE_S}
    Click Element    ${MODULE_MODEL}
    Sleep    3s
    Scroll Element Into View    ${SELECT_MODULE_MODEL_S}
    Sleep    3s
    Click Element    ${SELECT_MODULE_MODEL_S}
    Input Text    ${MODULE_COUNT_S}    18

    Click Element    ${INVERTER_MAKE_S}
    Scroll Element Into View    ${SELECT_INVERTER_MAKE_S}
    Click Element    ${SELECT_INVERTER_MAKE_S}
    Click Element    ${INVERTER_MODEL_S}
    Sleep    3s
    Scroll Element Into View    ${SELECT_INVERTER_MODEL_S}
    Sleep    3s
    Click Element    ${SELECT_INVERTER_MODEL_S}
    Input Text    ${INVERTER_COUNT_S}    18


    Click Element    ${+INVERTER}
    Click Element    ${-INVERTER}
    Click Element    ${DELETE_INV_YES}
    Sleep    3s
    Choose File    ${UPLOAD_ATTACHMENT_S}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    2s
    Input Text    ${SITE_COMMENTS}    Automation Site Assessment
    Click Element    ${SITE_SUBMIT_BUTTON}
    Sleep    2s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PAYMENT_CANCEL}
    Sleep    2s
    Click Element    ${PAYMENT_CANCEL}  
    Sleep    5s

user payment done through local search
    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${ASSESSMENT_ASSIGN_BUTTON}
    Click Element    ${ASSESSMENT_ASSIGN_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${PAYMENT_CONFIRM_1} 
    Click Element    ${PAYMENT_CONFIRM_1}
user payment through global search
    Wait Until Element Is Visible    ${ASSESSMENT_GLOBAL_SEARCH}    15s
    Click Element    ${ASSESSMENT_GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${ASSESSMENT_GLOBAL_SEARCH_INPUT}
    Input Text    ${ASSESSMENT_GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${ASSESSMENT_GLOBAL_SEARCH_INPUT}    ENTER
    ${ASSESSMENT_NAMESEC}    Replace String    ${ASSESSMENT_NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${ASSESSMENT_NAMESEC}    8s
    Sleep    3s
    Click Element    ${ASSESSMENT_NAMESEC}
    Sleep    3s
    Wait Until Element Is Visible    ${ASSESSMENT_GLOBAL_ASSIGN}    8s
    Sleep    2s
    Click Element    ${ASSESSMENT_GLOBAL_ASSIGN}
    Sleep    3S
    Wait Until Element Is Visible    ${PAYMENT_CONFIRM_1} 
    Click Element    ${PAYMENT_CONFIRM_1}
    Sleep    5s    
user edit site assessment request 
    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    ${ASSESSMENT_NAMESEC}    Replace String    ${ASSESSMENT_NAMESEC}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${ASSESSMENT_NAMESEC1}    8s
    Sleep    3s
    Click Element    ${ASSESSMENT_NAMESEC1}
    Wait Until Element Is Visible    ${ASSESSMENT_EDIT_BUTTON}
    Sleep    3S
    Click Element    ${ASSESSMENT_EDIT_BUTTON}
    Sleep    2s
user accept and assign designer of site assessment request    
    The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User navigates to the sales proposal module    ${WMADMIN}
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_ACCEPT}
    Click Element    ${ASSESSMENT_ACCEPT}
    Sleep    5s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_ASSIGN}
    Click Element    ${ASSESSMENT_ASSIGN}
    Sleep    3s
    Click Element    ${PRELIM_DESIGNER_SEARCH}
    Sleep    3s
    Input Text    ${PRELIM_DESIGNER_SEARCH}    	Wattmonk New Designer
    Sleep    3s
    Click Element    ${ASSIGN_PRELIM_DESIGNER}
    Sleep    4s
user should be completed site assessment request by designer
    The user opens the wattmonk URL    %{WM.PRELIMDESIGNER}    %{WM.PRELIMDESIGNER.PSW}
    Sleep    4s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${DESIGNER_LOCAL_SEARCH}
    Click Element    ${DESIGNER_LOCAL_SEARCH}
    Input Text    ${DESIGNER_LOCAL_SEARCH}    ${random_fullname}
    Sleep    6s
    Click Element    ${ASSESSMENT_DETAILS_PAGE}
    Sleep    6s
    Choose File    ${ASSESSMENT_FILE_UPLOAD}    ${PDF_FILE_PATH}
    Sleep    2s
    Click Element    ${ASSESSMENT_COMMENT} 
    Sleep    2s
    Input Text    ${ASSESSMENT_COMMENT}    Assessment file uploaded
    Sleep    4s
    Click Element    ${DESIGNER_SUBMIT}
    Sleep    6s
User assign analyst of design completed request
    The user opens the wattmonk URL   %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User navigates to the sales proposal module    ${WMADMIN}
    Sleep    5s
    Click Element    ${DESIGN_COMPLETED_SECTION}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    4s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSIGN_ANALYST}
    Click Element    ${ASSIGN_ANALYST}
    Sleep    3s
    Click Element    ${ANALYST_SEARCH}
    Input Text    ${ANALYST_SEARCH}    Amber Heard
    Sleep    3s
    Click Element    ${ASSIGN_PRELIM_DESIGNER}
    Sleep    5s
user should be completed site assessment request by analyst
    User assign analyst of design completed request
    The user opens the wattmonk URL   %{WM.ANALYST}    %{WM.ANALYST.PSW}
    Sleep    2s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ANALYST_LOCAL_SEARCH} 
    Click Element    ${ANALYST_LOCAL_SEARCH} 
    Input Text    ${ANALYST_LOCAL_SEARCH}     ${random_fullname}
    Sleep    3s
    Click Element    ${ASSESSMENT_DETAILS_PAGE}
    Sleep    3s
    Choose File    ${ANALYST_FILE_UPLOAD}    ${PDF_FILE_PATH}
    Sleep    3s
    Click Element    ${ANALYST_COMMENT} 
    Sleep    3s
    Input Text    ${ANALYST_COMMENT}    Assessment file reviewed and completed
    Sleep    2s
    Click Element    ${ANALYST_PASS_BUTTON}
    Sleep    3s    
    Wait Until Element Is Visible    ${DELIVERED_BUTTON}
    Sleep    3s
    Click Element    ${DELIVERED_BUTTON}
    Sleep    4s
User create a new sales proposal request
    [Arguments]
    ...    ${Navigate}=${False}
    ...    ${Property Type}=Residendial  
    ...    ${COMPANY_NAME}=${False}
    ...    ${PAYMENT_CONFIRM}=PRE

    ${Random_email}    Get Random Email
    ${random_fullname}    Generate Prefixed Full Name
    Set Test Variable    ${random_fullname}
    Wait Until Keyword Succeeds    10s    1x    Click Element    ${SALES_PROPOSAL_FORM}
    Set Text On Element Via UI    ${random_fullname}    ${S_NAME}
    Sleep    3s
    Set Text On Element Via UI    ${Random_email}    ${SITE_EMAIL}
    Sleep    3s
    # Input Text    ${ADDRESS}    1122 King Rd
    # Sleep    5s
    Click Element    ${SADDRESS}
    Sleep    2s
    Input Text    ${SADDRESS}    7777
    Sleep    3s
    Press Keys    ${SADDRESS}    ARROW_DOWN
    Sleep    3s
    Press Keys    ${SADDRESS}    ENTER
    Input Text    ${ANNUAL_CONSUMPTION_ELECTRICITY}    45000
    IF    '${COMPANY_NAME}' == '${True}'
        Wait Until Element Is Visible    ${COMPANY_NAME_FIELD}    5S
        Click Element    ${COMPANY_NAME_FIELD}
        Wait Until Element Is Visible    ${POST_COMPANY_SELECT}    timeout=5s
        Click Element    ${POST_COMPANY_SELECT}
    END
    
    Click Element    ${MODULE_MAKE_S}
    Scroll Element Into View    ${SELECT_MODULE_MAKE_S}
    Click Element    ${SELECT_MODULE_MAKE_S}
    Click Element    ${MODULE_MODEL}
    Sleep    3s
    Scroll Element Into View    ${SELECT_MODULE_MODEL_S}
    Sleep    3s
    Click Element    ${SELECT_MODULE_MODEL_S}
    Input Text    ${S_MODULE_COUNT}    18

    Click Element    ${INVERTER_MAKE_S}
    Scroll Element Into View    ${SELECT_INVERTER_MAKE_S}
    Click Element    ${SELECT_INVERTER_MAKE_S}
    Click Element    ${INVERTER_MODEL_S}
    Sleep    3s
    Scroll Element Into View    ${SELECT_INVERTER_MODEL_S}
    Sleep    3s
    Click Element    ${SELECT_INVERTER_MODEL_S}
    Input Text    ${INVERTER_COUNT_S}    18


    Click Element    ${+INVERTER}
    Click Element    ${-INVERTER}
    Click Element    ${DELETE_INV_YES}
    Sleep    3s
    Click Element    ${UTILITY_NAME}
    Wait Until Element Is Visible    ${UTILITY_NAME_SEARCH}    10s
    Input Text    ${UTILITY_NAME_SEARCH}    Austin
    Sleep    5s
    Press Keys    ${UTILITY_NAME_SEARCH}    ARROW_DOWN
    Sleep    5s
    Press Keys    ${UTILITY_NAME_SEARCH}    ENTER
    Sleep    3s
    Input Text    ${UTILITY_RATE}    30
    Sleep    2s
    Click Element    ${ANY_INCENTIVES}
    Press Keys    ${ANY_INCENTIVES}    ARROW_DOWN
    Press Keys    ${ANY_INCENTIVES}    ENTER
    Sleep    2s
    Input Text    ${COST_SYSTEM_$/WATT}    70
    Sleep    2s
    Input Text    ${REPRESENTATIVE}    Test7238
    Sleep    3s
    Choose File    ${S_UPLOAD_ATTACHMENT}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    2s
    Input Text    ${S_COMMENTS}    Automation Site Assessment
    Click Element    ${S_SUBMIT_BUTTON}
    Sleep    5s
    Wait Until Element Is Visible    ${PAYMENT_CANCEL} 
    Sleep    3s
    Click Element    ${PAYMENT_CANCEL} 
    Sleep    5s
User raised revision request of delivered site assessment request
    The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    User navigates to the sales proposal module    ${POSTCL}
    Sleep    3s
    Click Element    ${DELIVERED_SECTION}
    Sleep    3s
    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${REVISION_BUTTON_PRELIM}
    Click Element    ${REVISION_BUTTON_PRELIM}
    Sleep    5s
    Click Element    ${REVISION_COMMENTS_PRELIM}
    Input Text    ${REVISION_COMMENTS_PRELIM}    Send for revision
    Wait Until Element Is Visible    ${PRELIM_REVISION_SUBMIT}
    Click Element    ${PRELIM_REVISION_SUBMIT}
    Sleep    5s
Hold and Unhold site assesment request from wattmonk side
    The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User navigates to the sales proposal module    ${WMADMIN}
    
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PRELIM_MORE_OPTIONS}
    Click Element    ${PRELIM_MORE_OPTIONS}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${HOLD_PRELIM_BUTTON}
    Click Element    ${HOLD_PRELIM_BUTTON}
    Click Element    ${HOLD_COMMENTS}
    Input Text    ${HOLD_COMMENTS}    File On Hold
    Sleep    2s
    Choose File    ${HOLD_ATTACHMENT}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    3s
    Click Element    ${HOLD_SUBMIT_BUTTON}
    Sleep    5s
    Wait Until Element Is Visible    ${UNHOLD_SECTION}
    Click Element    ${UNHOLD_SECTION}
    Sleep    3s
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${UNHOLD_BUTTON}
    Click Element    ${UNHOLD_BUTTON}
    Sleep    2s
    Click Element    ${HOLD_COMMENTS}
    Input Text    ${HOLD_COMMENTS}    File UnHold
    Sleep    2s
    Choose File    ${HOLD_ATTACHMENT}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    3s
    Wait Until Element Is Visible    ${HOLD_SUBMIT_BUTTON}
    Click Element    ${HOLD_SUBMIT_BUTTON}
    Sleep    5s
    Wait Until Element Is Visible    //div[@id="New"]
    Click Element    //div[@id="New"]
    Sleep    2s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_ASSIGN}
    Click Element    ${ASSESSMENT_ASSIGN}
    Sleep    3s
    Click Element    ${PRELIM_DESIGNER_SEARCH}
    Sleep    3s
    Input Text    ${PRELIM_DESIGNER_SEARCH}    	Wattmonk New Designer
    Sleep    3s
    Click Element    ${ASSIGN_PRELIM_DESIGNER}
    user should be completed site assessment request by designer
    user should be completed site assessment request by analyst
Hold and Unhold sales proposal request from wattmonk side
    The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    User navigates to the sales proposal module    ${WMADMIN}
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${PRELIM_MORE_OPTIONS}
    Click Element    ${PRELIM_MORE_OPTIONS}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${HOLD_PRELIM_BUTTON}
    Click Element    ${HOLD_PRELIM_BUTTON}
    Click Element    ${HOLD_COMMENTS}
    Input Text    ${HOLD_COMMENTS}    File On Hold
    Sleep    2s
    Choose File    ${HOLD_ATTACHMENT}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    3s
    Click Element    ${HOLD_SUBMIT_BUTTON}
    Sleep    5s
    Wait Until Element Is Visible    ${UNHOLD_SECTION}
    Click Element    ${UNHOLD_SECTION}
    Sleep    3s
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${UNHOLD_BUTTON}
    Click Element    ${UNHOLD_BUTTON}
    Sleep    2s
    Click Element    ${HOLD_COMMENTS}
    Input Text    ${HOLD_COMMENTS}    File UnHold
    Sleep    2s
    Choose File    ${HOLD_ATTACHMENT}    ${ARCHITECTURAL_FILE_PATH}
    Sleep    3s
    Wait Until Element Is Visible    ${HOLD_SUBMIT_BUTTON}
    Click Element    ${HOLD_SUBMIT_BUTTON}
    Sleep    5s
    Wait Until Element Is Visible    //div[@id="New"]
    Click Element    //div[@id="New"]
    Sleep    2s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_LOCAL_SEARCH}
    Click Element    ${ASSESSMENT_LOCAL_SEARCH}
    Input Text    ${ASSESSMENT_LOCAL_SEARCH}    ${random_fullname}
    Sleep    3s
    Wait Until Keyword Succeeds    10x    2s    Wait Until Element Is Visible    ${ASSESSMENT_ASSIGN}
    Click Element    ${ASSESSMENT_ASSIGN}
    Sleep    3s
    Click Element    ${PRELIM_DESIGNER_SEARCH}
    Sleep    3s
    Input Text    ${PRELIM_DESIGNER_SEARCH}    	Wattmonk New Designer
    Sleep    3s
    Click Element    ${ASSIGN_PRELIM_DESIGNER}
    user should be completed site assessment request by designer
    user should be completed site assessment request by analyst


    







        

        

