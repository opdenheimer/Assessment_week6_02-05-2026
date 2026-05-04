*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    ssl_fix.py
*** Variables ***
${BASE_URL}    https://www.shoppersstack.com/shopping
${USER_EMAIL}  platipusperry@gmail.com
${USER_PASSWORD}  Agentperry123
${USER_ROLE}  SHOPPER

*** Keywords ***
Get Bearer Token 
    Create Session    shopper_session    ${BASE_URL}  verify=${False}
    
    ${payload}=    Create Dictionary
    ...  email=${USER_EMAIL}
    ...  password=${USER_PASSWORD}
    ...  role=${USER_ROLE}
     
    ${response}=  Post On Session    shopper_session    /users/login   json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=  Set Variable    ${response.json()}
    ${token}=  Get From Dictionary    ${body}[data]    jwtToken
    
    Set Suite Variable    ${token}
    ${USER_ID}=  Get From Dictionary    ${body}[data]    userId
    Set Suite Variable   ${SHOPPER_ID}  ${USER_ID}
