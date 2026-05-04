*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Shopper_login
    [Documentation]    Test case to verify shopper login functionality
    Create Session    shopper_session    ${BASE_URL}    verify=False
    
    ${payload}=    Create Dictionary    
    ...    email=${USER_EMAIL}    
    ...    password=${USER_PASSWORD}
    ...    role=${USER_ROLE}
    
    ${response}=   POST On Session    shopper_session    users/login   json=${payload}
    
    Should Be Equal As Integers    ${response.status_code}    200
    
    ${body}=   Set Variable    ${response.json()}

    ${fetched_email}=  Get From Dictionary    ${body}[data]    email
    Should Be Equal    ${fetched_email}    ${USER_EMAIL}

Find Shopper data by shopperId
    [Documentation]    Test case to verify fetching shopper data by shopperId
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${response}=   GET On Session    shopper_session    /shoppers/${SHOPPER_ID}   headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=   Set Variable    ${response.json()}
    Log To Console    ${body}

Update the shopper Details
    [Documentation]    Test case to verify updating shopper details
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${payload}=    Create Dictionary
    ...    city=Delhi
    ...    country=India
    ...    email=ace02@gmail.com
    ...    firstName=string
    ...    gender=MALE
    ...    lastName=Stark
    ...    password=iloveyou3000
    ...    phone=9012345678
    ...    state=Bangalore
    ...    zoneId=ALPHA

    ${response}=   PATCH On Session    shopper_session    /shoppers/${SHOPPER_ID}   headers=${headers}   json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=   Set Variable    ${response.json()}
    Log To Console    ${body}