*** Settings ***
Resource    ../resources/keywords.robot


*** Test Cases ***
#case1
Login Success
    Open Login Page
    Login With Credentials    admin1@gmail.com    admin123
     Wait For Elements State    text=Dashboard    visible 
#case2
Login Fail
    Open Login Page
    Login With Credentials    admin1@gmail.com    wrongpass
    Wait For Elements State    text=Invalid login credentials    

#case3
Admin Login
    Open Login Page
    Login With Credentials    admin1@gmail.com    admin123
     Wait For Elements State    text=Dashboard    visible  

#case4
Staff Login
    Open Login Page
    Login With Credentials    game@gmail.com    game123
     Wait For Elements State    text=POS   visible  

Staff Cannot Access Dashboard
    Open Login Page
    Login With Credentials    game@gmail.com    game123
    Wait For Elements State    text=POS    visible  
    Go To    http://localhost:3000/dashboard
    Wait For Elements State    text=POS    visible    timeout=10s
    ${url}=    Get Url
    Should Be Equal    ${url}    http://localhost:3000/pos
    