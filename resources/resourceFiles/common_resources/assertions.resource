*** Settings ***
Resource    ../../../resources/resourceFiles/global.resource

*** Keywords ***
Verify Status Code 200
    [Arguments]    ${response}
    # #Log to console    ${response}
    #Log to console    ${response.status_code}        
    Should Be Equal As Integers    ${response.status_code}    200    Status code should be 200 
    
Verify Status Code 201
    [Arguments]    ${response}
    # #Log to console    ${response}
    # #Log to console    ${response.status_code}        
    Should Be Equal As Integers    ${response.status_code}    201 
    
Verify Status Code 404
    [Arguments]    ${response}
    # #Log to console    ${response}
    # #Log to console    ${response.status_code}        
    Should Be Equal As Integers    ${response.status_code}    404 
    
Verify Status Code 204
    [Arguments]    ${response}
    Should Be Equal As Integers    ${response.status_code}    204

Verify Status Code 422
    [Arguments]    ${response} 
    #  #Log to console    ${response}
    # #Log to console    ${response.status_code}        
    Should Be Equal As Integers    ${response.status_code}    422    Status code should be 422

Verify Status Code 500
    [Arguments]    ${responses}
    # #Log to console    ${responses}
    # #Log to console    ${responses.status_code}        
    Should Be Equal As Integers    ${responses.status_code}    500
    
Validate Response values
    [Arguments]    ${response_content}  ${response_field}
    ${response_contentUpdated}  convert to string  ${response_content}
    should contain  ${response_contentUpdated}  ${response_field}   ${response_field} is not found in the response
    # #Log to console  ${response_field} validated successfully in Response.
    
Validate particular Response value
    [Arguments]    ${response_ValueActual}    ${response_ValueExpected}
    ${response_ValueActual}  convert to string  ${response_ValueActual}
    Should Be Equal  ${response_ValueActual}  ${response_ValueExpected}
    ...   ${response_ValueActual} appearing in response is not matching with expected value ${response_ValueExpected}
    

Validate particular Response value for a variable
    [Arguments]   ${variableName}    ${response_ValueActual}     ${response_ValueExpected}
    ${response_ValueActual}  convert to string  ${response_ValueActual}
    Should Be Equal  ${response_ValueActual}  ${response_ValueExpected}
    ...   ${response_ValueActual} for variable ${variableName}  is not matching with expected value  ${response_ValueExpected}
    
Verify None value for a variable 
    [Arguments]    ${variableValue}  ${msg}       
    Should Not Be Equal    ${variableValue}    ${None}      ${msg}  

Verify and compare two Dictionary using contain
    [Arguments]  ${mainDictionary}   ${subDictionary}   ${msg}
    Dictionary Should Contain Sub Dictionary   ${mainDictionary}  ${subDictionary}   ${msg}

Verify and compare two Dictionary
    [Arguments]  ${firstDictionary}   ${secondDictionary}  ${msg} 
    Dictionaries Should Be Equal   ${firstDictionary}  ${secondDictionary}   ${msg}

Check Difference is in +-1 Range
    [Arguments]    ${value1}    ${value2}
    ${difference}       Evaluate        ${value1}-${value2}
    IF      -1 <= ${difference} <= 1
        Should be True      ${True}         ${value1} is not same as : ${value2}
    ELSE
        Should Not Be True        ${True}       ${value1} is not same as : ${value2}
    END