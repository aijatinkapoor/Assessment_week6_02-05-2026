*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Returns all the default products
    Create Session    shopper_session    ${BASE_URL}    verify=False
    
    ${headers}=  Create Dictionary    Authorization=Bearer ${token}
    
    ${q_params}=  Create Dictionary    zoneId=ALPHA

    ${response}=   GET On Session    shopper_session    /products/alpha    headers=${headers}   params=${q_params}

    Should Be Equal As Integers    ${response.status_code}    200