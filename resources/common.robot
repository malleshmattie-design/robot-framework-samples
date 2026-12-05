---

robot
*** Settings ***
Library    SeleniumLibrary
Library    RequestsLibrary
Library    Collections
Library    String


*** Variables ***
${BROWSER}          chrome
${IMPLICIT_WAIT}    10
${BASE_URL}         https://practicetestautomation.com/practice-test-login
${API_URL}          https://jsonplaceholder.typicode.com
${VALID_USER}       student
${VALID_PASS}       Password123


*** Keywords ***
Open Browser And Navigate
    [Arguments]    ${url}=${BASE_URL}
    Open Browser    ${url}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}

Close Browser Session
    Close Browser

Enter Login Credentials
    [Arguments]    ${username}    ${password}
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button  id=submit

Verify Login Success
    Page Should Contain Element    class=post-title
    Page Should Contain            Logged In Successfully

Verify Error Message
    [Arguments]    ${expected_message}
    Element Should Be Visible      id=error
    Element Should Contain         id=error    ${expected_message}

Create API Session
    Create Session    jsonplaceholder    ${API_URL}

Validate Status Code
    [Arguments]    ${response}    ${expected_code}
    Should Be Equal As Integers    ${response.status_code}    ${expected_code}

Validate Response Has Key
    [Arguments]    ${response_json}    ${key}
    Dictionary Should Contain Key    ${response_json}    ${key}

---
