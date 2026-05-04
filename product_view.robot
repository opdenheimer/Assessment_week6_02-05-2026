*** Settings ***
Library           RequestsLibrary
Library           Collections
Library            ssl_fix.py
Resource          Bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Product View Action
    [Documentation]  Returns all the default products
    Create Session  productview_session  ${BASE_URL}  verify=False

    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  productview_session  /products/alpha  headers=${header}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}