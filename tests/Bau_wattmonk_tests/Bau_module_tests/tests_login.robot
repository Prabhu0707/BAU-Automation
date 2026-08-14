*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations
#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes


*** Test Cases ***
Verify that the user should be signed in from Wattmonk when entering correct email and password for client prepaid super admin user
    [Tags]    daily_run    Regression 
    Given User opens the wattmonk url
    When User enter the email and password    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    And Click on sign in button
    Then Verify users should be signed in wattmonk successfully    ${POSTCL}
    And Logout From wattmonk Via UI successfully    PREPAIDSADMIN    

Verify that the user should be signed in from Wattmonk when entering correct email and password for client prepaid admin user
    [Tags]    daily_run
    Given User opens the wattmonk url
    When User enter the email and password    %{WM.PREPAID.CL.ADMIN}    %{WM.PREPAID.CL.APSW}
    And Click on sign in button
    Then Verify users should be signed in wattmonk successfully    ${True}
    And Logout From wattmonk Via UI successfully    PREPAIDADMIN    ${True} 

Verify that the user should be signed in from Wattmonk when entering correct email and password for client postpaid super admin user
    [Tags]    daily_run
    Given User opens the wattmonk url
    When User enter the email and password    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}
    And Click on sign in button
    Then Verify users should be signed in wattmonk successfully
    Sleep    2s            
    And Logout From wattmonk Via UI successfully    POSTPAIDCLSADMIN    ${False}    

Verify that the user should be signed in from Wattmonk when entering correct email and password for client postpaid admin user
    [Tags]     daily_run
    Given User opens the wattmonk url
    When User enter the email and password    %{WM.POSTPAID.CL.ADMIN}    %{WM.POSTPAID.CL.SPSW}
    And Click on sign in button
    Then Verify users should be signed in wattmonk successfully    ${True}
    And Logout From wattmonk Via UI successfully    POSTPAIDCLADMIN    ${True}

Verify that the user should be signed in from Wattmonk when entering correct email and password for wattmonk admin user.
    [Tags]    daily_run
    Given User opens the wattmonk url
    When User enter the email and password    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    And Click on sign in button
    Then Verify users should be signed in wattmonk successfully    ${True}        
    And Logout From wattmonk Via UI successfully    WMADMINUSER    ${True}   

Verify that user should not be sign in from wattmonk when enter wrong email and password.
    [Tags]     daily_run
    Given User opens the wattmonk url
    When User enter incorrect email and password    %{WM.INCORRECT.USER}    %{WM.INCORRECT.PASS}
    And Click on sign in button
    Then Verify users should not be signed in wattmonk     



