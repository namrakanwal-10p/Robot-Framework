*** Settings ***
Library    SeleniumLibrary
Library    ../ai_suite/AIHelper.py

*** Variables ***
${URL}        https://practicetestautomation.com/practice-test-login/
${USERNAME}   student
${PASSWORD}   Password123

${PROMPT}     Generate a Robot Framework test step to log in as a user

*** Test Cases ***
AI-enhanced Login Test
    [Documentation]    Use AI to generate and log test steps for a login form
    [Tags]    Functional    AI

    Open Browser    ${URL}    chrome
    Maximize Browser Window

    ${ai_step}=    Generate Test Step    ${PROMPT}
    Log To Console    AI Suggested Step: ${ai_step}

    Input Text    id=username    ${USERNAME}
    Input Text    id=password    ${PASSWORD}
    Click Button    id=submit

    Wait Until Page Contains Element    //h1[text()='Logged In Successfully']
    Page Should Contain    Logged In Successfully

    Close Browser