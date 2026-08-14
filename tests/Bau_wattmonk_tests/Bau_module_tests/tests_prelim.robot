*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations

#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes


*** Test Cases ***
Verify that site assessment should be created successfully from wattmonk for prepaid client.
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
Verify that site assessment request should be payment through local search
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    Then user payment done through local search
Verify that site assessment request should be payment done through global search
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    Then user payment through global search
Verify that site assessment request should be edited
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    Then user edit site assessment request
Verify that site assessment request should be accepted and assign to designer 
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    Then user accept and assign designer of site assessment request

Verify that site assessment request should be completed by designer
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    Then user should be completed site assessment request by designer

Verify that design completed request should be assign to analyst
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    Then User assign analyst of design completed request


Verify that design completed request should be reviewed by analyst
    [Tags]    Regression1
    Sleep    10s
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    Then user should be completed site assessment request by analyst
    Sleep    10s

Verify that sales proposal should be created successfully from wattmonk for prepaid client.
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}

Verify that Sales Proposal request should be payment through local search
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    Then user payment done through local search

Verify that sales proposal request should be raised for revision of delivered request
    [Tags]    Regression1
    Sleep    10s
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    And user should be completed site assessment request by analyst
    Then User raised revision request of delivered site assessment request

Verify that site assessment request should be put on hold and unhold
    [Tags]    Regression1
    Sleep    10s
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new site assessment request    ${TRUE}
    And user payment done through local search
    Then Hold and Unhold site assesment request from wattmonk side
      
       
       











