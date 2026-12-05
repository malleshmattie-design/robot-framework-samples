---

robot
*** Settings ***
Library     RequestsLibrary
Library     Collections
Resource    ../resources/common.robot
Suite Setup    Create API Session


*** Test Cases ***

GET All Users
    [Documentation]    Verify GET all users returns 200 and list
    ${response}=       GET    jsonplaceholder    /users
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Should Not Be Empty         ${data}

GET Single User
    [Documentation]    Verify GET single user returns correct data
    ${response}=       GET    jsonplaceholder    /users/1
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Validate Response Has Key   ${data}    id
    Validate Response Has Key   ${data}    name
    Validate Response Has Key   ${data}    email

GET All Posts
    [Documentation]    Verify GET all posts returns 200
    ${response}=       GET    jsonplaceholder    /posts
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Length Should Be            ${data}    100

GET Single Post
    [Documentation]    Verify GET single post returns correct schema
    ${response}=       GET    jsonplaceholder    /posts/1
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Validate Response Has Key   ${data}    id
    Validate Response Has Key   ${data}    title
    Validate Response Has Key   ${data}    body
    Validate Response Has Key   ${data}    userId

POST Create New Post
    [Documentation]    Verify POST creates a new post successfully
    ${payload}=        Create Dictionary
    ...                title=Robot Framework Test
    ...                body=Created by Robot Framework
    ...                userId=${1}
    ${response}=       POST    jsonplaceholder    /posts    json=${payload}
    Validate Status Code        ${response}    201
    ${data}=           Set Variable    ${response.json()}
    Validate Response Has Key   ${data}    id
    Should Be Equal As Strings  ${data}[title]    Robot Framework Test

PUT Update Post
    [Documentation]    Verify PUT updates a post completely
    ${payload}=        Create Dictionary
    ...                id=${1}
    ...                title=Updated by Robot Framework
    ...                body=Full update via PUT
    ...                userId=${1}
    ${response}=       PUT    jsonplaceholder    /posts/1    json=${payload}
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Should Be Equal As Strings  ${data}[title]    Updated by Robot Framework

PATCH Update Post Title
    [Documentation]    Verify PATCH partially updates a post
    ${payload}=        Create Dictionary    title=Patched Title
    ${response}=       PATCH    jsonplaceholder    /posts/1    json=${payload}
    Validate Status Code        ${response}    200
    ${data}=           Set Variable    ${response.json()}
    Should Be Equal As Strings  ${data}[title]    Patched Title

DELETE Post
    [Documentation]    Verify DELETE removes a post successfully
    ${response}=       DELETE    jsonplaceholder    /posts/1
    Validate Status Code        ${response}    200

GET Invalid User Returns 404
    [Documentation]    Verify 404 returned for nonexistent user
    ${response}=       GET    jsonplaceholder    /users/99999    expected_status=404
    Validate Status Code        ${response}    404

---
