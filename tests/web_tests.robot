---

robot
*** Settings ***
Library     SeleniumLibrary
Resource    ../resources/common.robot
Suite Setup       Open Browser And Navigate
Suite Teardown    Close Browser Session


*** Test Cases ***

Valid Login Test
    [Documentation]    Verify successful login with valid credentials
    Enter Login Credentials    ${VALID_USER}    ${VALID_PASS}
    Verify Login Success

Invalid Username Test
    [Documentation]    Verify error message for invalid username
    Open Browser And Navigate
    Enter Login Credentials    wronguser    ${VALID_PASS}
    Verify Error Message       Your username is invalid

Invalid Password Test
    [Documentation]    Verify error message for invalid password
    Open Browser And Navigate
    Enter Login Credentials    ${VALID_USER}    wrongpassword
    Verify Error Message       Your password is invalid

Empty Username Test
    [Documentation]    Verify error shown when username is empty
    Open Browser And Navigate
    Enter Login Credentials    ${EMPTY}    ${VALID_PASS}
    Element Should Be Visible  id=error

Empty Password Test
    [Documentation]    Verify error shown when password is empty
    Open Browser And Navigate
    Enter Login Credentials    ${VALID_USER}    ${EMPTY}
    Element Should Be Visible  id=error

Page Title Verification
    [Documentation]    Verify login page title is correct
    Open Browser And Navigate
    Title Should Contain       Login

Login Button Visible
    [Documentation]    Verify login button is present on page
    Open Browser And Navigate
    Element Should Be Visible  id=submit

Username Field Visible
    [Documentation]    Verify username input field is present
    Open Browser And Navigate
    Element Should Be Visible  id=username

Password Field Visible
    [Documentation]    Verify password input field is present
    Open Browser And Navigate
    Element Should Be Visible  id=password

---
