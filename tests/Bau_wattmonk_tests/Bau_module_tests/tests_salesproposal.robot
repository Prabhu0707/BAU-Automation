*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations

#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes


*** Test Cases ***
Verify that Sales Proposal request should be payment done through global search
     [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    Then user payment through global search

Verify that Sales Proposal request should be edited       
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    Then user edit site assessment request

Verify that sales proposal request should be accepted and assign to designer 
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    Then user accept and assign designer of site assessment request

Verify that sales proposal request should be completed by designer
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    Then user should be completed site assessment request by designer

Verify that design completed sales proposal request should be assign to analyst    
     Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    Then User assign analyst of design completed request

Verify that design completed sales proposal request should be reviewed by analyst
    [Tags]    Regression
    Sleep    10s
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    Then user should be completed site assessment request by analyst

Verify that sales proposal request should be on hold and unhold from wattmonk side
    [Tags]    Regression
    Sleep    10s
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    then Hold and Unhold sales proposal request from wattmonk side

Verify that sales proposal delivered request should be raised for revision of delivered request
    [Tags]    daily_run    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User navigates to the sales proposal module    ${POSTCL}     
    And User create a new sales proposal request    ${TRUE}
    And user payment done through local search
    And user accept and assign designer of site assessment request
    And user should be completed site assessment request by designer
    And User assign analyst of design completed request
    And user should be completed site assessment request by analyst
    Then User raised revision request of delivered site assessment request
