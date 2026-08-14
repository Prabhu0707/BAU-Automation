*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations

#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes


*** Test Cases ***
Verify that survey request should be created successfully from wattmonk for prepaid client.
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Workorder Module    ${POSTCL}      
    And User create a new survey request    ${TRUE}

Verify that surevy request should be accepted and assign to surveyorv ensite side
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Workorder Module    ${POSTCL}      
    And User create a new survey request    ${TRUE}
    Then Survey Request Assigned To Surveyor Successfully
Verify that survey request should be assigned successfully to Ensite
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Workorder Module    ${POSTCL}      
    And User create a new survey request    ${TRUE}
    And Survey Request Assigned To Surveyor Successfully
    Then 
       