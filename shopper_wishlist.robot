*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    ssl_fix.py
Resource    bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Add a product to the wishlist
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    
    ${payload}=    Create Dictionary
    ...    productId=51
    ...    quantity=1
    
    ${response}=   POST On Session    shopper_session    /shoppers/${SHOPPER_ID}/wishlist  headers=${headers}  json=${payload}

    Should Be Equal As Integers    ${response.status_code}    201

Get all the products from wishlist
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=    Create Dictionary    Authorization=Bearer ${token}
    
    ${response}=   GET On Session    shopper_session    /shoppers/${SHOPPER_ID}/wishlist  headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    200
    
    ${body}=   Set Variable    ${response.json()}
    Log To Console    ${body}
    
Delete a product from wishlist
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=    Create Dictionary    Authorization=Bearer ${token}

    ${response}=   DELETE On Session    shopper_session    /shoppers/${SHOPPER_ID}/wishlist/51  headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    204