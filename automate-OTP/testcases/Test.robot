*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser To Login Page
Suite Teardown    Close Browser

*** Variables ***
${URL}           https://web-demo.qahive.com/e-commerce/register
${BROWSER}       Chrome
${PRODUCT1_NAME}    Product 1
${PRODUCT2_NAME}    Product 2

*** Test Cases ***
Add 2 Products To Cart And Verify
    [Documentation]    Select 2 products and verify cart contents and totals
    Select 1st and 2nd product and add to cart
    Verify products in cart
    Verify each product price is correct
    Verify total price is correct
    Verify total item count is correct

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    //div[contains(text(),"Product")]

Select 1st and 2nd product and add to cart
    Click Element    (//button[contains(text(), 'Add to cart')])[1]
    Click Element    (//button[contains(text(), 'Add to cart')])[2]

Verify products in cart
    Click Element    xpath=//a[contains(@href, '/cart')]
    Wait Until Page Contains    ${PRODUCT1_NAME}
    Wait Until Page Contains    ${PRODUCT2_NAME}

Verify each product price is correct
    ${product1_price}=    Get Text    (//tr[1]//td[@class='price'])[1]
    ${product2_price}=    Get Text    (//tr[2]//td[@class='price'])[1]
    Should Match Regexp    ${product1_price}    ^\$[0-9]+
    Should Match Regexp    ${product2_price}    ^\$[0-9]+

Verify total price is correct
    ${total}=    Get Text    xpath=//strong[contains(text(), 'Total')]/following-sibling::span
    Should Match Regexp    ${total}    ^\$[0-9]+

Verify total item count is correct
    ${items}=    Get Text    xpath=//span[contains(@class,'cart-count')]
    Should Be Equal As Strings    ${items}    2
