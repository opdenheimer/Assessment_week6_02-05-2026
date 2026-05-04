*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***

Add a product to the cart
    Create Session    shopper_session    ${BASE_URL}    verify=False 
    
    ${headers}=    Create Dictionary   Authorization=Bearer ${token}
    
    ${payload}=    Create Dictionary    
    ...    productId=51
    ...    quantity=2
    
    ${response}=   POST On Session    shopper_session    /shoppers/${SHOPPER_ID}/carts  headers=${headers}  json=${payload}
    
    Should Be Equal As Integers    ${response.status_code}    201
    
    ${body}=  Set Variable    ${response.json()}
    ${item_id}=  Get From Dictionary    ${body}[data]    itemId

    Set Suite Variable    ${ITEM_ID}    ${item_id}

Get all the products from the cart
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=    Create Dictionary   Authorization=Bearer ${token}

    ${response}=   GET On Session    shopper_session    /shoppers/${SHOPPER_ID}/carts  headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=  Set Variable    ${response.json()}
    Log To Console    ${body}

Update a product in the cart
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=    Create Dictionary   Authorization=Bearer ${token}

    ${payload}=    Create Dictionary
    ...    poductId=51
    ...    quantity=3

    ${response}=   PUT On Session    shopper_session    /shoppers/${SHOPPER_ID}/carts/${ITEM_ID}  headers=${headers}  json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200

Delete a product from the cart
    Create Session    shopper_session    ${BASE_URL}    verify=False
    
    ${headers}=    Create Dictionary   Authorization=Bearer ${token}

    ${response}=   DELETE On Session    shopper_session    /shoppers/${SHOPPER_ID}/carts/51  headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    200