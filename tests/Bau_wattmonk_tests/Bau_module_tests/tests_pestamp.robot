*** Settings ***
Resource            ..//..//../resources/resourceFiles/global.resource
Resource    ../../../resources/resourceFiles/UI_Resources/PeStamp.resource
Suite Setup         Get All Base URLs
Test Setup          Setup Configurations
Test Teardown       TearDown Configurations
#Suite Teardown      Wattmonk Suite Teardown
Test Timeout        10 minutes


*** Test Cases ***

verify that pestamp should be created successfully from wattmonk for prepaid client Residendial and Structural
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Residendial    ROOF    Structural    PV     ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    RES    ROOF    RESI    PV    RES    CLIENT
   

verify that pestamp should be created successfully from wattmonk for prepaid client Residendial and Electrical
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Residendial    BOTH    Electrical    Battery   ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    RES    BOTH    RESI    Battery    ELEC    CLIENT

 
verify that pestamp should be created successfully fom wattmonk for postpaid client Residendial and Electrical
    [Tags]     PStamp
    Given The user opens the wattmonk URl    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}        
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Residendial    CARPORT    Electrical    Battery       ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    PLEX    Carport    RESI    Battery    ELEC    CLIENT
    
    

verify that pestamp should be created successfully from wattmonk admind Residendial and Structural 
    [Tags]     PStamp
   Given The user opens the wattmonk url    %{WM.ADMIN.USERNAME}          %{WM.ADMIN.PASSWORD}
   When User Navigates To The Pestamp Module    ${WMADMIN}
   And user create a new PE stamp    ${False}    Residendial    CARPORT   Structural   PV    ${True}    POST
    Sleep    10s    
   Then Verify PE stamp should be successfully created before Payment    COMM    Carport    RESI    PV    RES    ENSITE    

verify that pestamp should be created successfully from wattmonk admin Residendial and electrical Structural both
   [Tags]     PStamp
   Given The user opens the wattmonk url      %{WM.ADMIN.USERNAME}          %{WM.ADMIN.PASSWORD}
   When User Navigates To The Pestamp Module    ${WMADMIN}
   And user create a new PE stamp    ${False}    Residendial    BOTH    Both    PVBattery    ${True}    POST
   Then Verify PE stamp should be successfully created before Payment    COMM    BOTH    RESI    PV    RES    ENSITE

verify that pestamp payment successfully from Wattmonk when payment done request search from global search 
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    Sleep    5s
    And user create a new PE stamp    ${False}    Residendial    GROUND    Both    PVBattery    ${False}    WM
    And user search a request for global domain and make payment 
    Then Verify that PE stamp Payment should be successfully Deducted 

verify that pestamp payment successfully from wattmonk when payment done request search from local search 
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    And user create a new PE stamp    ${False}    Residendial    BOTH    Structural    PV     ${False}    WM 
    Sleep    5s
    And user search a request for local search and make payment 
    Then Verify that PE stamp Payment should be successfully Deducted 

verify that pestamp request update the details successfully Residendial and Structural
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    And user create a new PE stamp    ${False}    Residendial    BOTH    Structural    PV     ${False}    WM 
    Sleep    5s
    Then user edit the pe stamp request from details page

verify that pestamp should be created successfully from wattmonk for prepaid client Commercial and Structural
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Commercial    CARPORT    Structural    PV     ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    RES    Carport    COMM    PV    RES    CLIENT
    #Then Verify PE stamp should be successfully created

verify that pestamp should be created successfully from wattmonk for prepaid client Commercial and Electrical
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Commercial    ROOF    Electrical    Battery     ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    RES    ROOF    COMM    Battery    ELEC    CLIENT    
    #Then Verify PE stamp should be successfully created    

verify that pestamp should be created successfully fom wattmonk for postpaid client Commercial and Structural
    [Tags]     PStamp
    Given The user opens the wattmonk URl    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}        
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Commercial    ROOF    Structural    PV       ${False}    CANCEL    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    POS    ROOF    COMM    PV    RES    CLIENT 
    #Then Verify PE stamp should be successfully created

verify that pestamp should be created successfully fom wattmonk for postpaid client Commercial and Electrical
    [Tags]     PStamp
    Given The user opens the wattmonk URl    %{WM.POSTPAID.CL.SADMIN}    %{WM.POSTPAID.CL.SPSW}        
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Commercial    CARPORT    Electrical    Battery       ${False}    CANCEL    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    POS    Carport    COMM    Battery    ELEC    CLIENT
    #Then Verify PE stamp should be successfully created

verify that pestamp should be created successfully from wattmonk admind Commercial and Structural 
    [Tags]     PStamp
   Given The user opens the wattmonk url    %{WM.ADMIN.USERNAME}          %{WM.ADMIN.PASSWORD}
   When User Navigates To The Pestamp Module    ${WMADMIN}
   And user create a new PE stamp    ${False}    Commercial    BOTH   Structural   PV    ${True}    POST
   Sleep    10S
   Then Verify that PE stamp Payment should be successfully Deducted 

verify that pestamp should be created successfully from wattmonk admind Commercial and Electrical
    [Tags]     PStamp
   Given The user opens the wattmonk url    %{WM.ADMIN.USERNAME}          %{WM.ADMIN.PASSWORD}
   When User Navigates To The Pestamp Module    ${WMADMIN}
   And user create a new PE stamp    ${False}    Commercial    CARPORT   Electrical   Battery    ${True}    POST  
   Sleep    10S
   #And user search a request for local search and make payment
   Then Verify that PE stamp Payment should be successfully Deducted 

verify that pestamp should be created successfully from wattmonk for prepaid client Residendial for roof
    [Tags]    PStamp   
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Residendial    ROOF    Structural    PV     ${False}    WM    
    Sleep    10s
    Then Verify PE stamp should be successfully created before Payment    RES    ROOF    RESI    PV    RES    CLIENT
    #Then Verify PE stamp should be successfully created   

Verify PE stamp should be successfully created before Payment
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}     
    And user create a new PE stamp    ${False}    Residendial    CARPORT    Structural    PV     ${False}    WM    
    Sleep    10s
    #Then Verify PE stamp should be successfully created 
    Then Verify PE stamp should be successfully created before Payment    RES    Carport    RESI    PV    RES    CLIENT    

verify that pestamp payment successfully from wattmonk when payment done request search from local search residendial request
    [Tags]    PStamp
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    And user create a new PE stamp    ${False}    Residendial    ROOF    Structural    PV     ${False}    WM 
    Sleep    5s
    And user search a request for local search and make payment 
    Then Verify that PE stamp Payment should be successfully Deducted
    And verify that new request should be displayed in the listing page under 'In Stamping' section in PE stamp module    RES    ROOF    RESI    PV    RES    CLIENT
    
    
verify that pestamp payment successfully from wattmonk when payment done request search from local search commercial request 
    [Tags]    PStamp    
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    And user create a new PE stamp    ${False}    Commercial    BOTH    Structural    PV     ${False}    WM 
    Sleep    5s
    And user search a request for local search and make payment    ${False} 
    Then Verify that PE stamp Payment should be successfully Deducted    

Verify PE stamp Payment should be successfully Deducted and order created.   
    [Tags]    PStamp 
    Given The user opens the wattmonk URL    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1}     
    When User Navigates To The Pestamp Module    ${POSTCL}  
    And user create a new PE stamp    ${False}    Residendial    BOTH    Structural    PV     ${False}    WM 
    Sleep    5s
    And user search a request for local search and make payment 
    Then Verify that PE stamp Payment should be successfully Deducted

Verify that request status should be moved In Stamping to delivered section for client side when Wattmonk side PE Engineer completes the request successfully
     [Tags]    PStamp
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     And user search a request for global domain and make payment
     Then user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
     And Verify that PE Super admin request should be assign to PE Engineer
      
verify that PE Stamp request should be raise PIL from delivered section 
    [Tags]    PStamp
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     And user search a request for global domain and make payment
     Then user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
     And Verify that PE Super admin request should be assign to PE Engineer
     And Raise PIL request from delivered sction


Verify that PE Stamp request should be raise PTO from delivered section
    [Tags]    PStamp    Regression1
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     And user search a request for global domain and make payment
     Then user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
     And Verify that PE Super admin request should be assign to PE Engineer
     And Raise Pto request from delivered sction
           
Verify that PE Stamp should be raise PE Stamp request with priority
    [Tags]     PStamp
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     Then User create PE Stamp request and mark priority check box

Verify that PE Stamp request should be raised Re Stamp from delivered section
    [Tags]    PStamp    Regression1
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     And user search a request for global domain and make payment
     Then user verify that PE Stamp request details and accepted by wattmonk admin    RES    ROOF    RESI    PV    RES    PENDING 
     And Verify that PE Super admin request should be assign to PE Engineer
     And Raise Restamp request of Pestamp delivered request sction
Verify that PE Stamp should be hold and unhold from wattmonk admin side
     [Tags]    PStamp
     Given The user opens the wattmonk url    %{WM.PREPAID.CL.SADMIN1}    %{WM.PREPAID.CL.SPSW1} 
     When user create a new PE stamp    ${True}    Residendial    ROOF    Both    PVBattery    ${False}    WM
     And user search a request for global domain and make payment
     Then User should be Hold and unhold pestamp request of PE Stamp
     And Verify that PE Super admin request should be assign to PE Engineer
     And Raise Restamp request of Pestamp delivered request sction  
     
      
         
   




  
 



          
