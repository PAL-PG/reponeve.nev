*** Settings ***
Library    Selenium2Library

*** Variables ***
${URL}              https://parking-garage-app.netlify.app/login
${BROWSER}          Chrome
${VALID_USER}       kivan@a.faszom
${VALID_PASS}       niggers

*** Keywords ***
Open Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    id:email

Login with standard user
    Open Login Page
    Input Text        id:email    ${VALID_USER}
    Input Password    id:password    ${VALID_PASS}
    Click Button      id:login-button
    Sleep    2s

Login with invalid credentials
    [Arguments]    ${email}    ${password}
    Open Login Page
    Input Text        id:email    ${email}
    Input Password    id:password    ${password}
    Click Button      id:login-button

Logout process
    Click Button      id:logout-button
    Wait Until Element Is Visible    id:login-button