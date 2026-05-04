*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    ssl_fix.py
Resource    ../auth/Bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Add a new address
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...    addressId=0
    ...    buildingInfo=122d
    ...    city=Bangalore
    ...    country=India
    ...    landmark=Bangalore
    ...    name=peterparker
    ...    phone=9012345678
    ...    pincode=432101
    ...    state=Karnataka
    ...    streetInfo=street65
    ...    type=home

    ${response}=    POST On Session    shopper_session    /shoppers/${SHOPPER_ID}/address    headers=${headers}   json=${payload}

    Should Be Equal As Integers    ${response.status_code}    201
    
    ${body}=   Set Variable    ${response.json()}
    ${address_id}=  Get From Dictionary    ${body}[data]    addressId
    Log To Console    Address ID: ${address_id}

    Set Global Variable     ${ADDRESS_ID}    ${address_id}


Get all the addresses
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${response}=    GET On Session    shopper_session    /shoppers/${SHOPPER_ID}/address    headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    200
    
Get a particular address by addressId
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${response}=    GET On Session    shopper_session    /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}    headers=${headers}
    
    Should Be Equal As Integers    ${response.status_code}    200
    
    ${body}=   Set Variable    ${response.json()}
    ${fetched_address_id}=  Get From Dictionary    ${body}[data]    addressId
    Should Be Equal    ${fetched_address_id}    ${ADDRESS_ID}


Update an added address
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...    addressId=0
    ...    buildingInfo=122d
    ...    city=Bangalore
    ...    country=India
    ...    landmark=whitefield
    ...    name=peterparker
    ...    phone=9012345678
    ...    pincode=432101
    ...    state=Karnataka
    ...    streetInfo=street65
    ...    type=home

    ${response}=    PUT On Session    shopper_session    /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}    headers=${headers}   json=${payload}

    Should Be Equal As Integers    ${response.status_code}    200
    
    ${body}=   Set Variable    ${response.json()}
    ${address_id}=  Get From Dictionary    ${body}[data]    addressId

    Set Suite Variable    ${ADDRESS_ID}    ${address_id}
    
Delete an address
    Create Session    shopper_session    ${BASE_URL}    verify=False

    ${headers}=  Create Dictionary    Authorization=Bearer ${token}

    ${response}=    DELETE On Session    shopper_session    /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}    headers=${headers}

    Should Be Equal As Integers    ${response.status_code}    204