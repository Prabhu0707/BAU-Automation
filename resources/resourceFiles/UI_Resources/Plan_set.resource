*** Settings ***
Resource    base.resource


*** Variables ***
${PRECSA}                           Prepaid_CL
${POSTCSA}                          Postpaid_CL
${WSA}                              Wattmonk_ADMIN

${SOLARISO}                         Solariso
${WAITING_FOR_ACCEPTANCE}           Waiting For Acceptance
${PENDING}                          Pending
${ACCEPTED}                         Accepted
${RESIDENTIAL}                      Residential
${COMMERCIAL}                       Commercial
${PV}                               Pv
${BATTERY}                          Battery
${PV+BATTERY}                       Pv+Battery
${EV_CHARGER}                       Ev Charger
${HOUSE_ROOF}                       House Roof
${GROUND_MOUNT}                     Ground Mount
${HOUSE_GROUND_MOUNT}               House Ground Mount
${CARPORT}                          Carport
${MOBILE_HOME}                      Mobile Home
${YES}                              Yes
${BATTERY_BACKUP_TYPE}              Whole

${LIST_SEARCH}                      //input[@placeholder="Search"]
${OPTIMIZER_LIST}                   //div[@id="input_permit_site_optimizer-panel"]
${ARCHITECTURAL_FILE_UPLOAD}        id=dropzone_planset_siteinformation_form_architectural
${FILE_PATH}                        ${EXECDIR}/tests/Bau_wattmonk_tests/Bau_module_tests/PDFiles/dummy-pdf_2.pdf
${UPLOAD_ATTACHMENT}                id=dropzone_planset_siteinformation_form_attachments
${UPLOAD_MODULE_LAYOUT}             id=dropzone_planset_siteinformation_form_moduleslayout

# Planset locators
${PLANSET_MENU}                     //div[@id="permit"]
${PLANSET_FORM}                     //button[@id="it_openPermit"]
${COMPANY_NAME_FIELD}               //div/mat-select[@id="dynamicId"]
${POST_COMPANY_SELECT}              (//mat-option/span[normalize-space(.)="Plexus Posp"])[1]
${CLIENT_PRIORITY}                  //label[@for='checkbox_priority-input']
${PLAN_NAME}                        //input[@id="input_permit_site_name"]
${PLAN_EMAIL}                       //input[@id="input_permit_site_email"]
${PHONE}                            //input[@id="input_permit_site_phone"]
${ADDRESS}                          //input[@id="input_permit_site_address"]
${UTILITY_ADDRESS}                  //input[@id="input_permit_site_typingaddress"]
${STATE}                            //input[@id="input_permit_site_state"]
${CITY}                             //input[@id="input_permit_site_city"]

${JOB_PV}                           //label[@for="radiobtn_permit_site_jobtype_pv-input"]
${JOB_BATTERY}                      //label[@for="radiobtn_permit_site_jobtype_battery-input"]
${JOB_PV+BATTERY}                   //label[@for="radiobtn_permit_site_jobtype_pvbattery-input"]
${JOB_EV_CHARGER}                   //label[@for="radiobtn_permit_site_jobtype_evcharger-input"]

${INSTALL_TYPE}                     //div/mat-select[@id="input_permit_site_installtype"]
${INSTALL_TYPE_HOUSEROOF}           //mat-option/span[normalize-space(.)="House Roof"]
${INSTALL_TYPE_GROUNDMOUNT}         //mat-option/span[normalize-space(.)="Ground Mount"]
${INSTALL_TYPE_HOUSEGROUNDMOUNT}    //mat-option/span[normalize-space(.)="House Ground Mount"]
${INSTALL_TYPE_CARPORT}             //mat-option/span[normalize-space(.)="Carport"]
${INSTALL_TYPE_MOBILEHOME}          //mat-option/span[normalize-space(.)="Mobile Home"]

${PROPERTY_RESIDENTIAL}             //label[@for="radiobtn_permit_site_projecttype_residential-input"]
${PROPERTY_COMMERCIAL}              //label[@for="radiobtn_permit_site_projecttype_commercial-input"]

${NEW_CONSTRUCTION_YES}             //label[@for="radiobtn_permit_site_newconstruction_yes-input"]
${NEW_CONSTRUCTION_NO}              //label[@for="radiobtn_permit_site_newconstruction_no-input"]

${ADD_EQUIPMENT}                    //div/mat-select[@id="select_permit_additionalequipment"]
${SELECT_EQUIPMENT}                 //mat-option/span[normalize-space(.)="Generator"]

${DOMESTIC_SKU}                     //label[@for="checkbox_pestamp_form_isonpriority_domesticSku-input"]

${MODULE_MAKE}                      //div/mat-select[@id="input_permit_site_modulemake"]
${SELECT_MODULE_MAKE}               //mat-option/span[normalize-space(.)="Q CELLS"]
${MODULE_MODEL}                     //div/mat-select[@id="input_permit_site_modulemodel"]
${SELECT_MODULE_MODEL}              //mat-option/span[normalize-space(.)="Q.Peak - DUO L-G7.2 400"]
${MODULE_COUNT}                     //input[@id="input_permit_site_modulecount"]

${BATTERY_MAKE}                     //div/mat-select[@id="input_permit_site_batterymake"]
${SELECT_BATTERY_MAKE}              //mat-option/span[normalize-space(.)="SolarEdge"]
${BATTERY_MODEL}                    //div/mat-select[@id="input_permit_site_batterymodel"]
${SELECT_BATTERY_MODEL}             //mat-option/span[normalize-space(.)="SolarEdge Energy Bank"]
${BATTERY_COUNT}                    //input[@id="input_permit_site_batterycount"]

${INVERTER_MAKE}                    //div/mat-select[@id="input_permit_site_invertermake"]
${SELECT_INVERTER_MAKE}             //mat-option/span[normalize-space(.)="ENPHASE"]

${LCF_YES}                          //button[@id="btn_continue"]
${LCF_NO}                           //button[@id="btn_discard"]

${INVERTER_MODEL}                   //div/mat-select[@id="input_permit_site_invertermodel"]
${SELECT_INVERTER_MODEL}            //mat-option/span[normalize-space(.)="IQ8PLUS -72-2-US (240V)"]
${INVERTER_COUNT}                   //input[@id="input_permit_site_invertercount"]

${+INVERTER}                        //button[@id="btn_permit_site_add"]
${MORE_INVERTER_MAKE}               (//div/mat-select[@id="input_permit_site_invertermake"])[2]
${SELECT_MORE_INVERTER_MAKE}        //mat-option/span[normalize-space(.)="SOLAREDGE"]
${MORE_INVERTER_MODEL}              (//div/mat-select[@id="input_permit_site_invertermodel"])[2]
${SELECT_MORE_INVERTER_MODEL}       //mat-option/span[normalize-space(.)="SE10000H-US"]
${MORE_INVERTER_COUNT}              (//input[@id="input_permit_site_invertercount"])[2]
${-INVERTER}                        //button[@id="btn_permit_site_remove"]
${DELETE_INV_YES}                   //button[@id="btn_continue"]
${DELETE_INV_NO}                    //button[@id="btn_discard"]

${ESI_ID}                           //input[@id="input_permit_site_esiid"]

${BATTERY_BACKUP_WHOLE}             //label[@for="radiobtn_permit_site_batterybackup_whole-input"]
${BATTERY_BACKUP_PARTIAL}           //label[@for="radiobtn_permit_site_batterybackup_partial-input"]
${BATTERY_BACKUP_NOBACKUP}          //label[@for="radiobtn_permit_site_batterybackup_nobackup-input"]

${OPTIMIZER_YES}                    //label[@for="radiobtn_permit_site_isoptimizeradded_yes-input"]
${OPTIMIZER}                        //div/mat-select[@id="input_permit_site_optimizer"]
${SELECT_OPTIMIZER}                 //mat-option/span[normalize-space(.)="S500"]

${EXISTING_SOLAR_YES}               //label[@for="tabs_permit_elecinfo_existingpvsolarsystem_yes-input"]
${EXI_MODULE_MAKE}                  //div/mat-select[@id="input_permit_existing_modulemake"]
${SELECT_EXI_MODULE_MAKE}           //mat-option/span[normalize-space(.)="CSUN"]
${EXI_MODULE_MODEL}                 //div/mat-select[@id="input_permit_existing_modulemodel"]
${SELECT_EXI_MODULE_MODEL}          //mat-option/span[normalize-space(.)="CSUN385-72MH"]
${EXI_MODULE_COUNT}                 (//input[@id="input_permit_elecinfo_invertercount"])[1]
${EXI_INVERTER_MAKE}                //div/mat-select[@id="input_permit_elecinfo_invertermake"]
${SELECT_EXI_INVERTER_MAKE}         //mat-option/span[normalize-space(.)="VOLTRONIC"]
${EXI_INVERTER_MODEL}               //div/mat-select[@id="input_permit_elecinfo_invertermodel"]
${SELECT_EXI_INVERTER_MODEL}        //mat-option/span[normalize-space(.)="AXPERT MAX 6500"]
${EXI_INVERTER_COUNT}               (//input[@id="input_permit_elecinfo_invertercount"])[2]

${PLANSET_AHJ_NAME}                 //div/mat-select[@id="input_permit_site_ahj"]
${PLANSET_AHJ_NAMESEARCHLOC}        //mat-select[@id="input_permit_site_ahj"]

${SELECT_PLANSET_AHJ}               //mat-option//span[normalize-space(.)="Austin city"]
${PLANSET_UTILITY}                  //div/mat-select[@id="input_permit_site_utilityname"]
${SELECT_PLANSET_UTILITY}           //mat-option//span[normalize-space(.)="Austin Electric"]
${RISK_CATEGORY}                    //div/mat-select[@id="input_permit_site_riskcategory"]
${SELECT_RISK_CATEGORY}             //mat-option/span[normalize-space(.)="IV"]
${EXPOSURE_CATEGORY}                //div/mat-select[@id="input_permit_site_exposurecategory"]
${SELECT_EXPOSURE_CATEGORY}         //mat-option/span[normalize-space(.)="C"]
${MSP}                              //div/mat-select[@id="input_permit_permit_msp"]
${SELECT_MSP}                       //mat-option/span[normalize-space(.)="Existing"]
${NEC}                              //div/mat-select[@id="input_permit_site_nec"]
${SELECT_NEC}                       //mat-option/span[text()='2023']
${IRC}                              //div/mat-select[@id="input_permit_site_irc"]
${SELECT_IRC}                       //mat-option/span[normalize-space(.)="2024"]

${HOUSE_MAP}                        //label[@for="btntoggle_permit_site_housemap-input"]
${HOUSE_PHOTO}                      //label[@for="btntoggle_permit_site_housephoto-input"]
${VICINITY_MAP}                     //label[@for="btntoggle_permit_site_vicinitymap-input"]
${VICINITY_PHOTO}                   //label[@for="btntoggle_permit_site_upload_vicinitymap-input"]
${PLANSET_COMMENTS}                 //div/textarea[@id="textarea_permit_site_comment"]

${PREFILLED_CHECKBOX}               //label[@for="checkbox_pestamp_form_isonpriority-input"]
${PLANSET_SUBMIT_BUTTON}            //button[@id="permit_submit"]
${PLANSET_PAYMENT_CANCEL}           //span[text()=" Cancel "]
${PLANSET_PAYMENT_CONFIRM}          //span[normalize-space(text())="Confirm"]
${LOCAL_SEARCH}                     //input[@placeholder="Search.."]
${GLOBAL_SEARCH}                    //search[@id="searchbar"]
${GLOBAL_SEARCH_INPUT}              //input[@id="searchinput"]
${NAME_SECTION}                     //span[@class="mat-option-text"]//p[normalize-space(.)="random_name"]
${GLOBAL_ASSIGN_BUTTON}             //button/span[normalize-space(.)="Assign"]
${MASTER_DETAILS_CLOSE}             //button[@id="btn_masterdetailpage_close"]
${CLEAR_LOCAL_SEARCH}               //div//button[@class="ng-star-inserted"]
${EDIT_PLANSET}                     //button[.//p[normalize-space(.)="Edit"]]
${NAME_FIELD}                       //div[@class="text-sm flex"]//p[@class="mat-tooltip-trigger max-w-36 truncate ... ng-star-inserted"]
${UPDATE_PLANSET_BUTTON}            //button[@id="permit_submit"]
${PLANSET_LIST_P&P}                 (//button[@id="btn_permit_list_assignclient"])[1]
${PLANSET_LIST_PAYMENT_CONFIRM}     //button[@id="_itConfirm"]

${ORDERS_MENU}                      //div[@id="transaction"]
${ORDERS_SEARCH}                    //input[@id="input_order_search"]
${SERVICE}                          //span[@class="ng-star-inserted"][normalize-space(.)="Plan Set"]
${ORDER_REQUEST_NAME}               //td[@id="it_fetchSurveyDetails"]
${ORDER_REQUEST_AMOUNT}             //tbody/tr[1]/td[5]/div[1]/span[1]
${PAYMENT_STATUS}                   (//*[normalize-space(.)="Succeeded"])[1]
${REMAINING_AMOUNT}                 //th[normalize-space(.)="Transaction"]
${USERS_PROFILE_BUTTON}             //button[@id='profile']
${USERS_SIGNOUT_BUTTON}             //button[@id='btn_profile_onSignout']

${PRE_COMPANY}                      //div/p[text()=" Solariso "]
${POST_COMPANY}                     //div/p[text()=" Plexus Posp "]
${VERIFY_ADDRESS}                   (//div/p[text()=" 7777 Forest Ln, Dallas, TX 75230, USA "])[1]
${CREATED_BY_PREPAID}               //div/p[text()=" Client Super "]
${CREATED_BY_POSTPAID}              //div/p[text()=" Plexus Super Admin "]
${VERIFY_RESIDENTIAL}               //div/p[text()="Residential "]
${VERIFY_COMMERCIAL}                //div/p[text()="Commercial "]
${VERIFY_PV}                        //div/p[text()=" PV "]
${VERIFY_BATTERY}                   //div/p[text()=" Battery "]
${VERIFY_PV+BATTERY}                //div/p[text()=" PV+Battery "]
${VERIFY_HOUSE_ROOF}                //div/p[text()=" House Roof "]
${VERIFY_GROUND_MOUNT}              //div/p[text()=" Ground Mount "]
${VERIFY_HOUSE_GROUND_MOUNT}        //div/p[text()=" House Ground Mount "]
${VERIFY_CARPORT}                   //div/p[text()=" Carport "]
${VERIFY_MOBILE_HOME}               //div/p[text()=" Mobile Home "]
${CLIENT_WAITING_FOR_ACCEPTANCE}    //div/p[text()="Waiting For Acceptance"]

${WM_PENDING}                       //div/p[text()="Pending"]
${WM_ACCEPTED}                      //div/p[text()="Accepted"]
${GLOBAL_ACCEPT_BUTTON}             //button[contains(@class,'mat-focus-indicator mr-2 globalsearch_button_font')][1]
${WM_GLOBAL_ASSIGN_BUTTON}          //button[contains(@class,'mat-focus-indicator mr-2 globalsearch_button_font')][1]
${WM_MASTERDETAILS_CLOSE}           //button[@id='btn_masterdetailpage_close']

${PROD_DESIGNER/ANALYST_SEARCH}     //input[@id='input_prelim_form_searchInputControl']
${PROD_DESIGNER/ANALYST}            //button[@id='assignDesign']
${SHORTING_LATEST}                  //div/mat-icon[text()=' arrow_upward ']
${PD/A_TIMER_START}                 //button[@mattooltip="Start Timer"]
${PD_REQUEST_OPEN}                  (//td[@id='permit_designer_fetchdesignDetails'])[1]
${PD/A_UPLOAD_DESIGN_FILE}          //input[@id='undefined']
${PD_COMMENTS}                      //div/textarea[@id='txtarea_masterdetailpage_designer_permitComments']
${PD_SUBMIT_BUTTON}                 //button[@id='btn_masterdetailpage_permit_uploadPermitDesign']
${PD_COMPLETED_TAB}                 //button[@id="btn_masterdetailpage_permit_uploadPermitDesign"]
${ANALYST_SHORTING_LATEST}          //div/mat-icon[text()=' arrow_upward ']
${ANALYST_REQUEST_OPEN}             (//td[@id='permit_analyst_fetchdesignDetails'])[1]
${ANALYST_COMMENTS}                 //div/textarea[@id='txtarea_masterdetailpage_analyst_permitComments']
${A_REVIEW_PASSED_BUTTON}           //button[@id='btn_masterdetailpage_permit_designPassed']
${A_REVIEW_FAILED_BUTTON}           //button[@id='btn_masterdetailpage_permit_designfailed']
${DELIVER_POPUP_SUBMIT_BUTTON}      //button[@id='designdelivery_submit']
${DELIVERED_TAB}                    //div[@id='Delivered']

${LOCAL_REVISION_BUTTON}            //div[@id="btn_permit_list_raisepestamp"]
${REVISION_REASONS_DROPDOWN}        //div/mat-select[@id='select_permit_additionalequipment']
${REASON_DESIGN_ERROR}              //mat-option/span[normalize-space(.)='Design Error']
${REVISION_NEXT_BUTTON}             //button[@id='designdecline_submit']
${REVISION_COMMENTS}                //div/textarea[@id='revision_comments']
${REVISION_UPLOAD_PHOTOS}           //input[@id='dropzone_planset_designresenddattachment']
${REVISION_SUBMIT_BUTTON}           //button[@id='designdecline_submit']
${GLOBAL_REVISION}                  //button[.//span[contains(normalize-space(),'Send For Revision')]]


*** Keywords ***
User navigates to the planset module
    [Arguments]    ${Sign_in}=${PRECSA}
    IF    "${Sign_in}" == "Prepaid_CL"
        Click On Element Via UI    ${CLOSED_DEMO_POPOPLOC}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE IF    "${Sign_in}" == "Postpaid_CL"
        Click On Element Via UI    ${SKIP_LOCATOR}    wait_timeout=${WAIT_TIMEOUT_MIN}
        Wait Until Element Is Visible    ${Home_TAB}    timeout=${WAIT_TIMEOUT_MIN}    error=${Home_TAB} is not visible
    ELSE
        Wait Until Element Is Visible    ${PLANSET_MENU}    timeout=5s
        Scroll Element Into View    ${PLANSET_MENU}
        Click Element    ${PLANSET_MENU}
    END

    Wait Until Element Is Visible    ${PLANSET_MENU}    timeout=5s
    Scroll Element Into View    ${PLANSET_MENU}
    Click Element    ${PLANSET_MENU}
    Log    User successfully navigated to planset module

User create a new planset request
    [Arguments]
    ...    ${Property_Type}=${RESIDENTIAL}
    ...    ${Job_Type}=${PV}
    ...    ${Installation}=${HOUSE_ROOF}
    ...    ${New_Construction}=${YES}
    ...    ${COMPANY_NAME}=${False}
    ...    ${PAYMENT_TYPE}=PRE
    ...    ${CLIENT_PRIORITY_STATUS}=${False}

    ${Random_Email}    Get Random Email
    ${Random_Fullname}    Generate Prefixed Full Name
    ${Random_Phone}    Generate Random Mobile Number
    Set Test Variable    ${random_fullname}
    Wait Until Element Is Visible    ${PLANSET_FORM}    timeout=5s
    Click Element    ${PLANSET_FORM}

    IF    "${CLIENT_PRIORITY_STATUS}" == "${True}"
        Wait Until Element Is Visible    ${CLIENT_PRIORITY}    timeout=5s
        Click Element    ${CLIENT_PRIORITY}
    END

    Set Text On Element Via UI    ${random_Fullname}    ${PLAN_NAME}
    Set Text On Element Via UI    ${Random_Email}    ${PLAN_EMAIL}
    Set Text On Element Via UI    ${Random_Phone}    ${PHONE}
    Input Text    ${ADDRESS}    7777
    Sleep    3s
    Press Keys    ${ADDRESS}    ARROW_DOWN
    Sleep    3s
    Press Keys    ${ADDRESS}    ENTER

    IF    "${COMPANY_NAME}" == "${True}"
        Wait Until Element Is Visible    ${COMPANY_NAME_FIELD}    2S
        Click Element    ${COMPANY_NAME_FIELD}
        Wait Until Element Is Visible    ${POST_COMPANY_SELECT}    timeout=5s
        Click Element    ${POST_COMPANY_SELECT}
    END

    IF    "${Job_Type}" == "${PV}"
        Click Element    ${JOB_PV}
    ELSE IF    "${Job_Type}" == "${BATTERY}"
        Click Element    ${JOB_BATTERY}
    ELSE IF    "${Job_Type}" == "${PV+BATTERY}"
        Click Element    ${JOB_PV+BATTERY}
    ELSE
        Click Element    ${JOB_EV_CHARGER}
    END

    IF    "${Job_Type}" != "${BATTERY}"
        Wait Until Element Is Visible    ${INSTALL_TYPE}
        Click Element    ${INSTALL_TYPE}
    END

    IF    "${Job_Type}" != "${BATTERY}"
        IF    "${Installation}" == "${HOUSE_ROOF}"
            # Click Element    ${INSTALL_TYPE}
            Wait Until Element Is Visible    ${INSTALL_TYPE_HOUSEROOF}    timeout=5s
            Click Element    ${INSTALL_TYPE_HOUSEROOF}
        ELSE IF    "${Installation}" == "${GROUND_MOUNT}"
            Wait Until Element Is Visible    ${INSTALL_TYPE_GROUNDMOUNT}    timeout=5s
            Click Element    ${INSTALL_TYPE_GROUNDMOUNT}
        ELSE IF    "${Installation}" == "${HOUSE_GROUND_MOUNT}"
            Wait Until Element Is Visible    ${INSTALL_TYPE_HOUSEGROUNDMOUNT}    timeout=5s
            Click Element    ${INSTALL_TYPE_HOUSEGROUNDMOUNT}
        ELSE IF    "${Installation}" == "${CARPORT}"
            Wait Until Element Is Visible    ${INSTALL_TYPE_CARPORT}    timeout=5s
            Click Element    ${INSTALL_TYPE_CARPORT}
        ELSE
            Wait Until Element Is Visible    ${INSTALL_TYPE_MOBILEHOME}    timeout=5s
            Click Element    ${INSTALL_TYPE_MOBILEHOME}
        END
    ELSE
        Log    Install Type field is disabled for Battery job type → skipping selection
    END

    IF    "${Property_Type}" == "${RESIDENTIAL}"
        Click Element    ${PROPERTY_RESIDENTIAL}
    ELSE
        Click Element    ${PROPERTY_COMMERCIAL}
    END

    IF    "${New_Construction}"=="${YES}"
        Click Element    ${NEW_CONSTRUCTION_YES}
        Choose File    ${ARCHITECTURAL_FILE_UPLOAD}    ${FILE_PATH}
    ELSE
        Click Element    ${NEW_CONSTRUCTION_NO}
    END

    Click Element    ${ADD_EQUIPMENT}
    Sleep    2s
    Wait Until Element Is Visible    ${SELECT_EQUIPMENT}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EQUIPMENT}

    Click Element    ${DOMESTIC_SKU}
    Sleep    2s
    Click Element    ${DOMESTIC_SKU}

    # IF    "${Job_Type}" == "${PV}" or "${Job_Type}" == "${PV+BATTERY}"
    Click Element    ${MODULE_MAKE}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    Q CELLS
    Wait Until Element Is Visible    ${SELECT_MODULE_MAKE}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_MODULE_MAKE}

    Click Element    ${MODULE_MODEL}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    Q.Peak - DUO L-G7.2 400
    Wait Until Element Is Visible    ${SELECT_MODULE_MODEL}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_MODULE_MODEL}

    Input Text    ${MODULE_COUNT}    18
    # ELSE
    #    Log    Skipping module configuration because Job Type is Battery
    # END

    IF    "${Job_Type}" == "${BATTERY}" or "${Job_Type}" == "${PV+BATTERY}"
        Click Element    ${BATTERY_MAKE}
        Sleep    2s
        Input Text    ${LIST_SEARCH}    SolarEdge
        Wait Until Element Is Visible    ${SELECT_BATTERY_MAKE}    timeout=5s
        Sleep    2s
        Click Element    ${SELECT_BATTERY_MAKE}

        Click Element    ${BATTERY_MODEL}
        Sleep    2s
        Input Text    ${LIST_SEARCH}    SolarEdge Energy Bank
        Wait Until Element Is Visible    ${SELECT_BATTERY_MODEL}    timeout=5s
        Sleep    2s
        Click Element    ${SELECT_BATTERY_MODEL}

        Input Text    ${BATTERY_COUNT}    1
    ELSE
        Log    Skipping battery configuration because Job Type is PV
    END

    # IF    "${Job_Type}" == "${PV}" or "${Job_Type}" == "${PV+BATTERY}"
    Click Element    ${INVERTER_MAKE}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    ENPHASE
    Wait Until Element Is Visible    ${SELECT_INVERTER_MAKE}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_INVERTER_MAKE}

    Sleep    2s
    Click Element    ${LCF_YES}

    Click Element    ${INVERTER_MODEL}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    IQ8PLUS -72-2-US (240V)
    Wait Until Element Is Visible    ${SELECT_INVERTER_MODEL}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_INVERTER_MODEL}

    Input Text    ${INVERTER_COUNT}    9
    # ELSE
    #    Log    Skipping module configuration because Job Type is Battery
    # END

    Sleep    2s
    IF    "${Job_Type}" == "${PV}"
        Click Element    ${+INVERTER}
        # Click Element    ${-INVERTER}
        # Click Element    ${DELETE_INV_YES}
        Click Element    ${MORE_INVERTER_MAKE}
        Sleep    2s
        Input Text    ${LIST_SEARCH}    SOLAREDGE
        Wait Until Element Is Visible    ${SELECT_MORE_INVERTER_MAKE}    timeout=5s
        Sleep    2s
        Click Element    ${SELECT_MORE_INVERTER_MAKE}

        Click Element    ${MORE_INVERTER_MODEL}
        Sleep    2s
        Input Text    ${LIST_SEARCH}    SE10000H-US
        Wait Until Element Is Visible    ${SELECT_MORE_INVERTER_MODEL}    timeout=5s
        Sleep    2s
        Click Element    ${SELECT_MORE_INVERTER_MODEL}

        Input Text    ${MORE_INVERTER_COUNT}    9
    ELSE
        Log    Skipping inverter configuration because Job Type is Battery or PV+Battery
    END

    # Sleep    2s
    # Wait Until Element Is Visible    ${ESI_ID}    7s
    # Input Text    ${ESI_ID}    10001234567890123
    Sleep    2s

    IF    "${Job_Type}" == "${PV}"
        Click Element    ${OPTIMIZER_YES}
        Sleep    2s
        Click Element    ${OPTIMIZER}
        Sleep    2s
        Scroll Element Into View    ${SELECT_OPTIMIZER}
        Click Element    ${SELECT_OPTIMIZER}
    ELSE
        Log    Optimizer field is disabled for Battery and PV+Battery job types → skipping selection
    END

    IF    "${Job_Type}" == "${PV+BATTERY}" or "${Job_Type}" == "${BATTERY}"
        IF    "${BATTERY_BACKUP_TYPE}" == "Whole"
            Click Element    ${BATTERY_BACKUP_WHOLE}
        ELSE IF    "${BATTERY_BACKUP_TYPE}" == "Partial"
            Click Element    ${BATTERY_BACKUP_PARTIAL}
        ELSE
            Click Element    ${BATTERY_BACKUP_NOBACKUP}
        END
    ELSE
        Log    Skipping battery backup selection for PV job type
    END

    Sleep    2s
    Click Element    ${EXISTING_SOLAR_YES}
    Click Element    ${EXI_MODULE_MAKE}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    CSUN
    Wait Until Element Is Visible    ${SELECT_EXI_MODULE_MAKE}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EXI_MODULE_MAKE}

    Click Element    ${EXI_MODULE_MODEL}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    CSUN385-72MH
    Wait Until Element Is Visible    ${SELECT_EXI_MODULE_MODEL}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EXI_MODULE_MODEL}

    Input Text    ${EXI_MODULE_COUNT}    12

    Click Element    ${EXI_INVERTER_MAKE}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    VOLTRONIC
    Wait Until Element Is Visible    ${SELECT_EXI_INVERTER_MAKE}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EXI_INVERTER_MAKE}

    Click Element    ${EXI_INVERTER_MODEL}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    AXPERT MAX 6500
    Wait Until Element Is Visible    ${SELECT_EXI_INVERTER_MODEL}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EXI_INVERTER_MODEL}
    Input Text    ${EXI_INVERTER_COUNT}    2
    Sleep    2s

    # Click Element    ${PLANSET_AHJ_NAME}
    # Sleep    2s
    # Input Text    ${PLANSET_AHJ_NAMESEARCHLOC}    Austin city
    # Sleep    5s
    # #Press Keys    ${PLANSET_AHJ_NAMESEARCHLOC}    ARROW_DOWN
    # #Sleep    3s
    # Press Keys    ${PLANSET_AHJ_NAMESEARCHLOC}    ENTER
    # Click Element    ${PLANSET_UTILITY}
    # Input Text    ${LIST_SEARCH}    Austin Electric
    # Sleep    3s
    # Press Keys    ${LIST_SEARCH}    ARROW_DOWN
    # Sleep    3s
    # Press Keys    ${LIST_SEARCH}    ENTER

    Scroll Element Into View    ${HOUSE_MAP}
    Sleep    4s
    Click Element    ${PLANSET_AHJ_NAME}
    Wait Until Element Is Visible    ${LIST_SEARCH}    10s
    Click Element    ${LIST_SEARCH}
    Input Text    ${LIST_SEARCH}    Austin city
    Sleep    5s
    Press Keys    ${LIST_SEARCH}    ARROW_DOWN
    Sleep    5s
    Press Keys    ${LIST_SEARCH}    ENTER
    # Input Text    ${PLANSET_AHJ_NAME}    Austin city
    Sleep    2s
    Click Element    ${PLANSET_UTILITY}
    Wait Until Element Is Visible    ${LIST_SEARCH}    15s
    Click Element    ${LIST_SEARCH}
    Input Text    ${LIST_SEARCH}    Austin
    Sleep    5s
    Press Keys    ${LIST_SEARCH}    ARROW_DOWN
    Sleep    5s
    Press Keys    ${LIST_SEARCH}    ENTER
    Click Element    ${RISK_CATEGORY}
    Sleep    2s
    Wait Until Element Is Visible    ${SELECT_RISK_CATEGORY}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_RISK_CATEGORY}

    Click Element    ${EXPOSURE_CATEGORY}
    Sleep    2s
    Wait Until Element Is Visible    ${SELECT_EXPOSURE_CATEGORY}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_EXPOSURE_CATEGORY}

    Click Element    ${MSP}
    Sleep    2s
    Wait Until Element Is Visible    ${SELECT_MSP}    timeout=10s
    Sleep    2s
    Click Element    ${SELECT_MSP}


    Click Element    ${HOUSE_MAP}
    Sleep    2s
    Wait Until Element Is Visible    ${HOUSE_PHOTO}    timeout=5s
    Sleep    2s
    Click Element    ${HOUSE_PHOTO}

    Click Element    ${VICINITY_MAP}
    Sleep    2s
    Wait Until Element Is Visible    ${VICINITY_PHOTO}    timeout=5s
    Sleep    2s
    Click Element    ${VICINITY_PHOTO}

    Choose File    ${UPLOAD_ATTACHMENT}    ${FILE_PATH}
    Sleep    2s
    Choose File    ${UPLOAD_MODULE_LAYOUT}    ${FILE_PATH}
    Sleep    2s
    Input Text    ${PLANSET_COMMENTS}    Automation Planset

    IF    "${COMPANY_NAME}" != "${True}"
        Click Element    ${PREFILLED_CHECKBOX}
    ELSE
        Log    Skipping Prefilled Checkbox because COMPANY_NAME is True
    END

    IF    '${PAYMENT_TYPE}' == 'PRE'
        Sleep    5s
        Wait Until Element Is Visible    ${PLANSET_PAYMENT_CONFIRM}    timeout=10s
        Click Element    ${PLANSET_PAYMENT_CONFIRM}
        Wait Until Element Is Visible    //div[@id="toast-container"]    7s
    ELSE IF    '${PAYMENT_TYPE}' == 'POST'
        Click Element    ${PLANSET_SUBMIT_BUTTON}
    ELSE
        Click Element    ${PLANSET_SUBMIT_BUTTON}
        # Sleep    15s
        Wait Until Keyword Succeeds    40x    2s
        ...    Click Element    ${PLANSET_PAYMENT_CANCEL}
    END

# Verify planset should be successfully created before Payment

User edit and update the planset request successfully from details page
    Sleep    5s
    Wait Until Element Is Visible    ${LOCAL_SEARCH}    5s
    Click Element    ${LOCAL_SEARCH}
    Input Text    ${LOCAL_SEARCH}    ${random_fullname}
    ${NAME_FIELD}    Replace String    ${NAME_FIELD}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_FIELD}    8s
    Sleep    5s
    Click Element    ${NAME_FIELD}
    Wait Until Element Is Visible    ${EDIT_PLANSET}    3s
    Click Element    ${EDIT_PLANSET}
    Sleep    5s

    Wait Until Element Is Visible    ${CLIENT_PRIORITY}    timeout=5s
    Click Element    ${CLIENT_PRIORITY}

    Click Element    ${PLAN_NAME}
    ${text}    Get Element Attribute    ${PLAN_NAME}    value
    WHILE    '${text}' != ''
        ${text}    Get Element Attribute    ${PLAN_NAME}    value
        Press Keys    ${PLAN_NAME}    BACKSPACE
    END
    Sleep    2s
    ${random_fullname1}    Generate Prefixed Full Name
    Input Text    ${PLAN_NAME}    ${random_fullname1}

    Click Element    ${PHONE}
    Clear Element Text    ${PHONE}
    ${Random_Phone1}    Generate Random Mobile Number
    Input Text    ${PHONE}    ${Random_Phone1}
    Sleep    2s

    Click Element    ${JOB_PV+BATTERY}
    Sleep    2s
    Click Element    ${BATTERY_MAKE}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    SolarEdge
    Wait Until Element Is Visible    ${SELECT_BATTERY_MAKE}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_BATTERY_MAKE}

    Click Element    ${BATTERY_MODEL}
    Sleep    2s
    Input Text    ${LIST_SEARCH}    SolarEdge Energy Bank
    Wait Until Element Is Visible    ${SELECT_BATTERY_MODEL}    timeout=5s
    Sleep    2s
    Click Element    ${SELECT_BATTERY_MODEL}

    Input Text    ${BATTERY_COUNT}    1
    Sleep    2s
    Click Element    ${BATTERY_BACKUP_PARTIAL}
    Sleep    2s
    Click Element    ${UPDATE_PLANSET_BUTTON}
    Sleep    5s
    Wait Until Element Is Enabled    ${PLANSET_PAYMENT_CANCEL}    10s
    Click Element    ${PLANSET_PAYMENT_CANCEL}
    Wait Until Element Is Visible    ${LOCAL_SEARCH}    5s
    Click Element    ${LOCAL_SEARCH}
    Sleep    2s
    Click Element    ${CLEAR_LOCAL_SEARCH}
    Input Text    ${LOCAL_SEARCH}    ${random_fullname1}
    ${NAME_FIELD}    Replace String    ${NAME_FIELD}    random_name    ${random_fullname1}
    Wait Until Element Is Visible    ${NAME_FIELD}    8s
    Click Element    ${PLANSET_LIST_P&P}
    Wait Until Element Is Visible    ${PLANSET_LIST_PAYMENT_CONFIRM}    15s
    Sleep    8s
    Wait Until Keyword Succeeds    15x    2s    Click Element    ${PLANSET_LIST_PAYMENT_CONFIRM}
    Sleep    7s
    #Wait Until Element Is Visible    //div[@id="toast-container"]

User search a request for global search and make the payment
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAME_SECTION}    Replace String    ${NAME_SECTION}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_SECTION}    8s
    Sleep    3s
    Click Element    ${NAME_SECTION}
    Wait Until Element Is Visible    ${GLOBAL_ASSIGN_BUTTON}    8s
    Click Element    ${GLOBAL_ASSIGN_BUTTON}
    Wait Until Element Is Visible    //span[normalize-space(text())="Confirm"]    10s
    Sleep    2s
    Click Element    //span[normalize-space(text())="Confirm"]
    Sleep    7s
    #Wait Until Element Is Visible    //div[@id="toast-container"]
    # Sleep    2s
    # Wait Until Element Is Visible    ${MASTER_DETAILS_CLOSE}
    # Click Element    ${MASTER_DETAILS_CLOSE}

    Sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Close Browser

User search a request from local search and make the payment
    [Arguments]    ${PREPAID}=${True}
    Wait Until Element Is Visible    ${LOCAL_SEARCH}    5s
    Click Element    ${LOCAL_SEARCH}
    Input Text    ${LOCAL_SEARCH}    ${random_fullname}
    ${NAME_FIELD}    Replace String    ${NAME_FIELD}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_FIELD}    8s
    Sleep    3s
    Wait Until Element Is Visible    ${PLANSET_LIST_P&P}    8s
    Click Element    ${PLANSET_LIST_P&P}
    Wait Until Element Is Visible    ${PLANSET_LIST_PAYMENT_CONFIRM}    10s
    Sleep    5s
    Click Element    ${PLANSET_LIST_PAYMENT_CONFIRM}
    Wait Until Element Is Visible    //div[@id="toast-container"]    10s
    
    Sleep    10s
    Scroll Element Into View    ${ORDERS_MENU}
    Click Element    ${ORDERS_MENU}
    Wait Until Element Is Visible    ${ORDERS_SEARCH}    5s
    Click Element    ${ORDERS_SEARCH}
    Input Text    ${ORDERS_SEARCH}    ${random_fullname}
    Wait Until Element Is Visible    ${SERVICE}    5s
    ${SERVICE}    Get Text    ${SERVICE}
    Should Be Equal    ${SERVICE}    Plan Set
    Sleep    2s
    ${SERVICE}    Get Text    ${ORDER_REQUEST_NAME}
    Sleep    2s
    Should Be Equal    ${SERVICE}    ${random_fullname}    ignore_case=True
    ${text}    Get Text    ${ORDER_REQUEST_AMOUNT}
    IF    "${PREPAID}"=="${True}"
        Should Be Equal As Strings    ${text}    $55.00
    ELSE
        Should Be Equal As Strings    ${text}    $0.00
    END
    ${text}    Get Text    ${PAYMENT_STATUS}
    Should Be Equal    ${text}    Succeeded
    ${text}    Get Text    ${REMAINING_AMOUNT}
    Should Not Be Equal    ${text}    $00.00
    ${raw}    Get Current Date
    ${orderdate}    Convert Date    ${raw}    date_format=%Y-%m-%d %H:%M:%S.%f    result_format=%d %b %Y
    Log    ${orderdate}
    ${xpath}    Set Variable    (//td//span[contains(@class,"text-sm")])[5]
    ${DATEST}    Get Text    ${xpath}
    Should Be Equal    ${DATEST}    ${orderdate}

Verify planset Payment should be successfully Deducted
    And The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    And User navigates to the planset module    Postpaid_CL
    Scroll Element Into View    ${ORDERS_MENU}
    Wait Until Element Is Visible    ${ORDERS_MENU}
    Click Element    ${ORDERS_MENU}
    Wait Until Element Is Visible    ${ORDERS_SEARCH}    7s
    Click Element    ${ORDERS_SEARCH}
    Input Text    ${ORDERS_SEARCH}    ${random_fullname}
    Sleep    4s
    Wait Until Element Is Visible    ${SERVICE}
    ${SERVICE}    Get Text    ${SERVICE}
    Should Be Equal    ${SERVICE}    Plan Set
    ${SERVICE}    Get Text    ${ORDER_REQUEST_NAME}
    Should Be Equal    ${SERVICE}    ${random_fullname}    ignore_case=True
    Wait Until Element Is Visible    ${ORDER_REQUEST_NAME}    5s

    Wait Until Element Is Visible    ${PAYMENT_STATUS}
    ${text}    Get Text    ${PAYMENT_STATUS}
    Should Be Equal    ${text}    Succeeded
    ${text}    Get Text    ${REMAINING_AMOUNT}
    Should Not Be Equal    ${text}    $00.00
    ${orderdate}    Get Current Date
    # ${DATEST}    Get Text    ${ORDER_DATE}
    # Should Be Equal    ${DATEST}    ${orderdate}

Wattmonk super admin verify the planset request details and then accepted
    [Arguments]
    ...    ${Request_Status}=${WAITING_FOR_ACCEPTANCE}
    ...    ${Company}=${SOLARISO}
    ...    ${Property_Type}=${RESIDENTIAL}
    ...    ${Job_Type}=${PV}
    ...    ${Installation}=${HOUSE_ROOF}

    Sleep    3S
    And The user opens the wattmonk url    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And User navigates to the planset module    ${WMADMIN}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAME_SECTION}    Replace String    ${NAME_SECTION}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_SECTION}    8s
    Sleep    3s
    Click Element    ${NAME_SECTION}

    # IF    "${Request_Status}"=="${WAITING_FOR_ACCEPTANCE}"
    #    Wait Until Element Is Visible    ${CLIENT_WAITING_FOR_ACCEPTANCE}    3S
    #    ${text}    Get Text    ${CLIENT_WAITING_FOR_ACCEPTANCE}
    #    Should Be Equal    ${text}    Waiting For Acceptance
    # ELSE IF    "${Request_Status}"=="${PENDING}"
    #    Wait Until Element Is Visible    ${WM_PENDING}    3S
    #    ${text}    Get Text    ${WM_PENDING}
    #    Should Be Equal    ${text}    Pending
    # ELSE IF    "${Request_Status}"=="${ACCEPTED}"
    #    Wait Until Element Is Visible    ${WM_ACCEPTED}    3S
    #    ${text}    Get Text    ${WM_ACCEPTED}
    #    Should Be Equal    ${text}    Accepted
    # END

    # IF    "${Company}" == "${SOLARISO}"
    #    Wait Until Element Is Visible    ${PRE_COMPANY}    3S
    #    ${text}    Get Text    ${PRE_COMPANY}
    #    Should Be Equal    ${text}    Solariso
    # ELSE
    #    Wait Until Element Is Visible    ${POST_COMPANY}    3S
    #    ${text}    Get Text    ${POST_COMPANY}
    #    Should Be Equal    ${text}    Plexus Posp
    # END

    # ${text}    Get Text    ${VERIFY_ADDRESS}
    # Should Be Equal    ${text}    7777 Forest Ln, Dallas, TX 75230, USA

    # IF    "${Company}"== "${SOLARISO}"
    #    Wait Until Element Is Visible    ${CREATED_BY_PREPAID}    3S
    #    ${text}    Get Text    ${CREATED_BY_PREPAID}
    #    Should Be Equal    ${text}    Client Super
    # ELSE
    #    Wait Until Element Is Visible    ${CREATED_BY_POSTPAID}    3S
    #    ${text}    Get Text    ${CREATED_BY_POSTPAID}
    #    Should Be Equal    ${text}    Plexus Super Admin
    # END

    # IF    "${Property_Type}" == "${RESIDENTIAL}"
    #    Wait Until Element Is Visible    ${VERIFY_RESIDENTIAL}    3S
    #    ${text}    Get Text    ${VERIFY_RESIDENTIAL}
    #    Should Be Equal    ${text}    Residential
    # ELSE
    #    Wait Until Element Is Visible    ${VERIFY_COMMERCIAL}    3S
    #    ${text}    Get Text    ${VERIFY_COMMERCIAL}
    #    Should Be Equal    ${text}    Commercial
    # END

    # IF    "${Job_Type}" == "${PV}"
    #    Wait Until Element Is Visible    ${VERIFY_PV}    3S
    #    ${text}    Get Text    ${VERIFY_PV}
    #    Should Be Equal    ${text}    PV
    # ELSE IF    "${Job_Type}" == "${BATTERY}"
    #    Wait Until Element Is Visible    ${VERIFY_BATTERY}    3S
    #    ${text}    Get Text    ${VERIFY_BATTERY}
    #    Should Be Equal    ${text}    Battery
    # ELSE
    #    Wait Until Element Is Visible    ${VERIFY_PV+BATTERY}    3S
    #    ${text}    Get Text    ${VERIFY_PV+BATTERY}
    #    Should Be Equal    ${text}    PV+Battery
    # END

    # IF    "${Installation}"=="${HOUSE_ROOF}"
    #    Wait Until Element Is Visible    ${VERIFY_HOUSE_ROOF}    3S
    #    ${text}    Get Text    ${VERIFY_HOUSE_ROOF}
    #    Should Be Equal    ${text}    House Roof
    # ELSE IF    "${Installation}"=="${GROUND_MOUNT}"
    #    Wait Until Element Is Visible    ${VERIFY_GROUND_MOUNT}    3S
    #    ${text}    Get Text    ${VERIFY_GROUND_MOUNT}
    #    Should Be Equal    ${text}    Ground Mount
    # ELSE IF    "${Installation}"=="${HOUSE_GROUND_MOUNT}"
    #    Wait Until Element Is Visible    ${VERIFY_HOUSE_GROUND_MOUNT}    3S
    #    ${text}    Get Text    ${VERIFY_HOUSE_GROUND_MOUNT}
    #    Should Be Equal    ${text}    House Ground Mount
    # ELSE IF    "${Installation}"=="${CARPORT}"
    #    Wait Until Element Is Visible    ${VERIFY_CARPORT}    3S
    #    ${text}    Get Text    ${VERIFY_CARPORT}
    #    Should Be Equal    ${text}    Carport
    # ELSE IF    "${Installation}"=="${MOBILE_HOME}"
    #    Wait Until Element Is Visible    ${VERIFY_MOBILE_HOME}    3S
    #    ${text}    Get Text    ${VERIFY_MOBILE_HOME}
    #    Should Be Equal    ${text}    Mobile Home
    # END

    Wait Until Element Is Visible    ${GLOBAL_ACCEPT_BUTTON}    5s
    Sleep    5s
    Click Element    ${GLOBAL_ACCEPT_BUTTON}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    7s
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAME_SECTION}    Replace String    ${NAME_SECTION}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_SECTION}    8s
    Sleep    3s
    Click Element    ${NAME_SECTION}

    Wait Until Element Is Visible    ${WM_GLOBAL_ASSIGN_BUTTON}    5s
    Sleep    5s
    Click Element    ${WM_GLOBAL_ASSIGN_BUTTON}
    Wait Until Element Is Visible    ${PROD_DESIGNER/ANALYST_SEARCH}
    Click Element    ${PROD_DESIGNER/ANALYST_SEARCH}
    Sleep    3s
    Input Text    ${PROD_DESIGNER/ANALYST_SEARCH}    Production New Designer
    Sleep    8s
    Wait Until Element Is Visible    ${PROD_DESIGNER/ANALYST}    10s
    Sleep    7s
    Click Element    ${PROD_DESIGNER/ANALYST}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    #Sleep    3s
    #Wait Until Element Is Visible    ${WM_MASTERDETAILS_CLOSE}    5s
    #Click Element    ${WM_MASTERDETAILS_CLOSE}

    Sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Close Browser

Production designer verify the planset request details and then complete
    And The user opens the wattmonk url    %{WM.PRODUCTIONDESIGNER}    %{WM.PRODUCTIONDESIGNER.PSW}
    Wait Until Element Is Visible    ${PLANSET_MENU}    15s
    Click Element    ${PLANSET_MENU}
    Sleep    5s
    Wait Until Element Is Visible    ${SHORTING_LATEST}    5s
    Click Element    ${SHORTING_LATEST}
    Sleep    3s
    Wait Until Element Is Visible    ${PD/A_TIMER_START}    5s
    Click Element    ${PD/A_TIMER_START}
    Sleep    5s
    Wait Until Element Is Visible    ${PD_REQUEST_OPEN}    5s
    Click Element    ${PD_REQUEST_OPEN}
    Sleep    5s
    Choose File    ${PD/A_UPLOAD_DESIGN_FILE}    ${FILE_PATH}
    Sleep    3s
    Input Text    ${PD_COMMENTS}    Automation Planset Design File Uploaded By Production Designer
    Sleep    5s
    Wait Until Element Is Visible    //button[@id="btn_masterdetailpage_permit_selfcheck"]    5s
    Click Element    //button[@id="btn_masterdetailpage_permit_selfcheck"]
    sleep    5s
    Wait Until Element Is Visible    //div//button//mat-icon[text()="close"]    5s
    Click Element    //div//button//mat-icon[text()="close"]
    sleep    5s
    Wait Until Element Is Visible    ${PD_SUBMIT_BUTTON}    5s
    Click Element    ${PD_SUBMIT_BUTTON}
    sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Sleep    5s
    Close Browser

Wattmonk super admin assign the request to analyst
    Sleep    3S
    And The user opens the wattmonk url    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And User navigates to the planset module    ${WMADMIN}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAME_SECTION}    Replace String    ${NAME_SECTION}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_SECTION}    8s
    Sleep    3s
    Click Element    ${NAME_SECTION}

    Wait Until Element Is Visible    ${WM_GLOBAL_ASSIGN_BUTTON}    5s
    Sleep    5s
    Click Element    ${WM_GLOBAL_ASSIGN_BUTTON}
    Wait Until Element Is Visible    ${PROD_DESIGNER/ANALYST_SEARCH}
    Click Element    ${PROD_DESIGNER/ANALYST_SEARCH}
    Sleep    5s
    Input Text    ${PROD_DESIGNER/ANALYST_SEARCH}    Amber Heard
    Sleep    7s
    Wait Until Element Is Visible    ${PROD_DESIGNER/ANALYST}    10s
    Click Element    ${PROD_DESIGNER/ANALYST}
    Wait Until Element Is Visible    //div[@id="toast-container"]
    Sleep    3s
    #Wait Until Element Is Visible    ${WM_MASTERDETAILS_CLOSE}    5s
    #Click Element    ${WM_MASTERDETAILS_CLOSE}

    Sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Sleep    5s
    Close Browser

Analyst verify the planset request details and then complete
    And The user opens the wattmonk url    %{WM.ANALYST}    %{WM.ANALYST.PSW}
    Wait Until Keyword Succeeds    20x    2s    Click Element    ${PLANSET_MENU}
    Wait Until Element Is Visible    ${ANALYST_SHORTING_LATEST}    5s
    Click Element    ${ANALYST_SHORTING_LATEST}
    Wait Until Element Is Visible    ${PD/A_TIMER_START}    5s
    Click Element    ${PD/A_TIMER_START}
    Sleep    5s
    Wait Until Element Is Visible    ${ANALYST_REQUEST_OPEN}    5s
    Click Element    ${ANALYST_REQUEST_OPEN}
    Sleep    5s
    Choose File    ${PD/A_UPLOAD_DESIGN_FILE}    ${FILE_PATH}
    Sleep    3s
    Input Text    ${ANALYST_COMMENTS}    Automation Planset Reviewed And Design File Uploaded By Analyst
    Sleep    2s
    Wait Until Element Is Visible    //button[@id="btn_masterdetailpage_permit_selfcheck"]    5s
    Click Element    //button[@id="btn_masterdetailpage_permit_selfcheck"]
    sleep    5s
    Wait Until Element Is Visible    //div//button//mat-icon[text()="close"]    5s
    Click Element    //div//button//mat-icon[text()="close"]
    sleep    5s
    Wait Until Element Is Visible    ${A_REVIEW_PASSED_BUTTON}    5s
    Click Element    ${A_REVIEW_PASSED_BUTTON}
    sleep    5s

    Wait Until Element Is Visible    ${DELIVER_POPUP_SUBMIT_BUTTON}    5s
    Click Element    ${DELIVER_POPUP_SUBMIT_BUTTON}
    sleep    10s

    Wait Until Element Is Visible    ${DELIVERED_TAB}    5s
    Click Element    ${DELIVERED_TAB}

    Sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Sleep    5s
    Close Browser

Wattmonk user verify the request under delivered tab
    And The user opens the wattmonk url    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And User navigates to the planset module    ${WMADMIN}
    Sleep    2s

    Wait Until Element Is Visible    ${DELIVERED_TAB}    5s
    Click Element    ${DELIVERED_TAB}
    Sleep    5s

    Sleep    5s
    Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    Click Element    ${USERS_PROFILE_BUTTON}
    Sleep    3s
    Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    Click Element    ${USERS_SIGNOUT_BUTTON}
    Sleep    5s
    Close Browser

Client user verify the request under delivered tab and raise the revision
    
    And The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    And User navigates to the planset module    Postpaid_CL
    Sleep    2s

    Wait Until Element Is Visible    ${DELIVERED_TAB}    5s
    Click Element    ${DELIVERED_TAB}
    Sleep    5s

    Wait Until Element Is Visible    ${GLOBAL_SEARCH}    15s
    Click Element    ${GLOBAL_SEARCH}
    Wait Until Element Is Visible    ${GLOBAL_SEARCH_INPUT}
    Input Text    ${GLOBAL_SEARCH_INPUT}    ${random_fullname}
    Press Keys    ${GLOBAL_SEARCH_INPUT}    ENTER
    ${NAME_SECTION}    Replace String    ${NAME_SECTION}    random_name    ${random_fullname}
    Wait Until Element Is Visible    ${NAME_SECTION}    8s
    Sleep    3s
    Click Element    ${NAME_SECTION}
    Sleep    3s

    Wait Until Element Is Visible    ${GLOBAL_REVISION}     5s
    Click Element    ${GLOBAL_REVISION} 
    Sleep    3s

    Wait Until Element Is Visible    ${REVISION_REASONS_DROPDOWN}    5s
    Click Element    ${REVISION_REASONS_DROPDOWN}
    Sleep    3s

    Wait Until Element Is Visible    ${REASON_DESIGN_ERROR}    5s
    Click Element    ${REASON_DESIGN_ERROR}
    Sleep    3s

    Wait Until Element Is Visible    ${REVISION_NEXT_BUTTON}    5s
    Click Element    ${REVISION_NEXT_BUTTON}
    Sleep    3s

    Wait Until Element Is Visible    ${REVISION_COMMENTS}    5s
    Input Text    ${REVISION_COMMENTS}    Raising revision for the incorrect design from client
    Sleep    3s

    Choose File    ${REVISION_UPLOAD_PHOTOS}    ${FILE_PATH}
    Sleep    3s

    Wait Until Element Is Visible    ${REVISION_SUBMIT_BUTTON}    5s
    Click Element    ${REVISION_SUBMIT_BUTTON}

    #Wait Until Element Is Visible    ${MASTER_DETAILS_CLOSE}
    #Click Element    ${MASTER_DETAILS_CLOSE}

    #Sleep    5s
    #Wait Until Element Is Visible    ${USERS_PROFILE_BUTTON}    3s
    #Click Element    ${USERS_PROFILE_BUTTON}
    #Sleep    3s
    #Wait Until Element Is Visible    ${USERS_SIGNOUT_BUTTON}    3s
    #Click Element    ${USERS_SIGNOUT_BUTTON}
    Sleep    5s
    Close Browser
    
