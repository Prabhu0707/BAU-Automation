*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource

Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations
# Suite Teardown    Wattmonk Suite Teardown
Test Timeout        20 minutes


*** Test Cases ***
Verify that planset should be created successfully from wattmonk for prepaid client with Residential, Pv and House Roof
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request    ${RESIDENTIAL}    ${PV}    ${HOUSE_ROOF}    ${YES}    ${False}    WM
    # Sleep    10s

Verify that planset should be created successfully from wattmonk for prepaid client with Residential, Battery and Carport
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request    ${RESIDENTIAL}    ${BATTERY}    ${CARPORT}    ${YES}    ${False}    WM
    # Sleep    10s

Verify that planset should be created successfully from wattmonk for prepaid client with Residential, Pv+Battery and Mobile Home
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request
    ...    ${RESIDENTIAL}
    ...    ${PV+BATTERY}
    ...    ${MOBILE_HOME}
    ...    ${YES}
    ...    ${False}
    ...    POST

Verify that planset should be created successfully from wattmonk for postpaid client with Residential, Pv and House Roof
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}
    When User navigates to the planset module    ${POSTCSA}
    And User create a new planset request    ${RESIDENTIAL}    ${PV}    ${HOUSE_ROOF}    ${YES}    ${False}    POST

Verify that planset should be created successfully from wattmonk admin with Residential, Battery and Carport
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.ADMIN.USERNAME}    %{WM.ADMIN.PASSWORD}
    When User navigates to the planset module    ${WSA}
    And User create a new planset request    ${RESIDENTIAL}    ${BATTERY}    ${CARPORT}    ${YES}    ${True}    POST

Verify that planset request edit and updated successfully from local search
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request    ${RESIDENTIAL}    ${PV}    ${HOUSE_ROOF}    ${YES}    ${False}    WM    ${True}
    Sleep    10s
    Then User edit and update the planset request successfully from details page

Verify the planset request payment complete successfully from the local serch
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request    ${RESIDENTIAL}    ${BATTERY}    ${CARPORT}    ${YES}    ${False}    WM
    Sleep    10s
    And User search a request from local search and make the payment
    Then Verify planset Payment should be successfully Deducted

Verify that planset request outsourced successfully from global search
    [Tags]    Planset
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request
    ...    ${RESIDENTIAL}
    ...    ${PV+BATTERY}
    ...    ${MOBILE_HOME}
    ...    ${YES}
    ...    ${False}
    ...    WM
    Sleep    10s
    And User search a request for global search and make the payment
    Then Verify planset Payment should be successfully Deducted

End to end flow of planset request from creation to delivery for prepaid client
    [Tags]    Planset    Regression1
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}
    When User navigates to the planset module    Postpaid_CL
    And User create a new planset request    ${RESIDENTIAL}    ${PV}    ${HOUSE_ROOF}    ${YES}    ${False}    WM    ${True}
    Sleep    10s
    Then User search a request for global search and make the payment
    And Wattmonk super admin verify the planset request details and then accepted
    ...    ${WAITING_FOR_ACCEPTANCE}
    ...    ${SOLARISO}
    ...    ${RESIDENTIAL}
    ...    ${PV}
    ...    ${HOUSE_ROOF}
    Then Production designer verify the planset request details and then complete
    And Wattmonk super admin assign the request to analyst
    Then Analyst verify the planset request details and then complete
    And Wattmonk user verify the request under delivered tab
    Sleep   7s
    Then Client user verify the request under delivered tab and raise the revision
