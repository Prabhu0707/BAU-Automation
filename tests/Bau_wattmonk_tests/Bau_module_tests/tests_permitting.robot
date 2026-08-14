*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations
#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes
*** Test Cases ***
Verify that the permitting should be created successfully from wattmonk for prepaid client super admin
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then Verify details page of permitting request

Verify that the permitting should be created successfully from wattmonk for postpaid client super admin
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}    
    Then Verify details page of permitting request    POS 
Verify that the permitting should be created successfully from wattmonk for wattmonk admin user
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    When User Navigates To The permitting Module    ${WMADMIN}
    And create a new permitting.    ${True}
    Then Verify details page of permitting request    POS 
Verify that User edit the permitting request from details page Successfully
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then User edit the permitting request from details page
Verify that payment successfully done from global search
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then Verify payment should be successfully done from global search
Verify that payment successfully done from local search.
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then Verify that payment successfully done from local search.
Verify that User Edit permitting request Successfully
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then Verify details page of permitting request
Verify that permitting request amount Successfully deducted from Wattmonk For Prepaid client
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    Then Verify that payment should be successfully deducted from client wallet    ${True}
Verify that permitting request details from wattmonk admin
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    And Verify that payment should be successfully deducted from client wallet    ${True}
    Then user verify the permitting request details from wattmonk side and accept and assign to operator
Verify that permitting request should be completed by Interconnection Operator
    [Tags]     Pto_Permitting    Regression
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The permitting Module    ${POSTCL}
    And create a new permitting.    CANCEL    ${False}
    And Verify that payment should be successfully deducted from client wallet    ${True}
    And user verify the permitting request details from wattmonk side and accept and assign to operator
    Then user verify and complete permitting request from operator side
