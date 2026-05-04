*** Settings ***
Library  RequestsLibrary
Library  Collections
Library    ssl_fix.py
Resource    ../auth/Bearer_token.robot

# Note: verify=False and disable_warnings=1 are used because the test environment uses self-signed SSL certificates.
# For production environments, use proper SSL certificates or pass the CA bundle path instead.
Test Setup    Get Bearer Token

*** Test Cases ***
Shopper_login
    [Documentation]    Test case to verify shopper login and get the profile details]
    Create Session    shopper_session    ${BASE_URL}  verify=${False}   disable_warnings=1

    ${payload}=    Create Dictionary
    ...  email=${USER_EMAIL}
    ...  password=${USER_PASSWORD}
    ...  role=${USER_ROLE}
    
    ${response}=  POST On Session  shopper_session    /users/login   json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200
    
    ${body}=  Set Variable    ${response.json()}
    
    ${fetched_email}=  Get From Dictionary    ${body}[data]    email
    Should Be Equal    ${fetched_email}    ${USER_EMAIL}
    
Find Shopper data by ShopperID
    [Documentation]    Test case to verify fetching shopper data by shopper Id
    Create Session    shopper_session    ${BASE_URL}  verify=${False}   disable_warnings=1

    ${header}=  Create Dictionary     Authorization=Bearer ${token}
    
    ${response}=  GET On Session    shopper_session    /shoppers/${SHOPPER_ID}   headers=${header}
    
    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=  Set Variable    ${response.json()}
    log to console    ${body}

Update the shopper Details
    [Documentation]    Test Case to update the  shopper details
    Create Session    shopper_session    ${BASE_URL}  verify=${False}   disable_warnings=1

    ${header}=  Create Dictionary     Authorization=Bearer ${token}

     ${payload}=  Create Dictionary
    ...  city=Bengaluru
    ...  country=India
    ...  email=${USER_EMAIL}
    ...  firstName=Platipus
    ...  gender=MALE
    ...  lastName=Perry
    ...  password=qwerty123
    ...  phone=9876543210
    ...  state=KA
    ...  zoneId=ALPHA

    ${response}=  PATCH On Session  shopper_session  /shoppers/${SHOPPER_ID}  headers=${header}  json=${payload}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}