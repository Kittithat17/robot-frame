*** Settings ***
Library    Browser

*** Keywords ***
Open Login Page
    New Browser    chromium   
    New Context
    New Page    http://localhost:3000/login

Login With Credentials
    [Arguments]    ${email}    ${password}
    Fill Text    [data-cy="email"]    ${email}
    Fill Text    [data-cy="password"]    ${password}
    Click    [data-cy="login-btn"]