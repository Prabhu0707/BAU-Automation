*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations
#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes
*** Test Cases ***

Verify that the PTO should be created successfully from wattmonk for prepaid client super admin
    [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL
Verify that the PTO should be created successfully from wattmonk for postpaid client
    [Tags]     Pto_Permitting    
    Given The user opens the wattmonk URL    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL
Verify that the PTO request should be created successfully from wattmonk admin
     [Tags]     Pto_Permitting    
    Given The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    When User Navigates To The PTO Module    ${WMADMIN}
    And User create a new PTO request    ${True}

Verify that the pto request should be edit successfully
      [Tags]     Pto_Permitting  
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}    
    Then User edit the pto request from details page
Verify that the pto request should be create and payment done through local search
       [Tags]     Pto_Permitting 
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}    
    And User edit the pto request from details page
    Then Confirm payment through local search
Verify that the pto request should be accept and assign operator
       [Tags]     Pto_Permitting
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}    
    And Confirm payment through local search
    Then user accept and assign PTO request to operator by admin
Verify that the user accept pto request and move to inprogress section
       [Tags]     Pto_Permitting  
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}
    And Confirm payment through local search
    And user accept and assign PTO request to operator by admin
    Then user accept pto request and move to inprogress section
Verify that the user complete pto request from interconnection inprogress section
        [Tags]     Pto_Permitting 
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}
    And Confirm payment through local search
    And user accept and assign PTO request to operator by admin
    And user accept pto request and move to inprogress section
    Then user complete pto request from interconnection inprogress section
Verify that the user send for pto request from interconnection operator cmpleted section
       [Tags]     Pto_Permitting  
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}
    And Confirm payment through local search
    And user accept and assign PTO request to operator by admin
    And user accept pto request and move to inprogress section
    And user complete pto request from interconnection inprogress section
    Then user send for pto from interconnection operator completed
Verify that the user complete the pto request 
       [Tags]     Pto_Permitting    Regression
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User Navigates To The PTO Module    ${POSTCL}
    And User create a new PTO request    CANCEL    ${False}
    And Confirm payment through local search
    And user accept and assign PTO request to operator by admin
    And user accept pto request and move to inprogress section
    And user complete pto request from interconnection inprogress section
    Then user complete pto request from pto inprogress section      

         




