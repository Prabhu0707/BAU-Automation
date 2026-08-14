*** Settings ***
Resource    ../../../resources/resourceFiles/global.resource


*** Variables ***
${wattmonk_base_url}    ${EMPTY}

*** Keywords ***
Get All Base URLs
    Load Env
    Set Global Variable    ${wattmonk_base_url}   %{WATTMONK.BASEURL}
 
Setup Configurations
    ${run_time_start}=      Get Time
    Set Global Variable    ${run_time_start}
    #Set Global Variable    ${STUDIO_STORE}    ${False}
    Create Session    wattmonk_session     ${wattmonk_base_url}    verify=true
   
TearDown Configurations
   
   #Log to console    ******* TearDown the configuration    ******
   Delete All Sessions
   Close All Browsers
   ${run_time_end}=    Get Time
   ${exec_time}=    Subtract Date From Date     ${run_time_end}     ${run_time_start}
   ${total_exec_time}=    Evaluate    ${exec_time}/60
   
   
   
   
Wattmonk Suite Teardown
     Run Keyword If Any Tests Failed    Capture Page Screenshot
 
    
        



#Add Result To Testrail
    #[Arguments]    ${case_id}    ${status_id}
    #${helper}=    Evaluate    __import__('testrail_helper').TestRailHelper()
    #${result}=    Call Method    ${helper}    add_result    ${case_id}    ${status_id}


#Add Result To Testrail
    #[Arguments]    ${case_id}    ${status_id}
   # ${helper}=    Evaluate    testrail_reporter.TestrailReporter()    # Initialize the TestrailReporter
   # ${result}=    Call Method    ${helper}    add_result    ${case_id}    ${status_id}    Test Name Placeholder    # Call add_result
    # You might want to log the result or handle it further

