*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    ../ai_suite/AIHelper.py

*** Variables ***
${URL}               https://demoqa.com/alerts
${EXPECTED_TEXT}     You clicked ar button   # ✅ fixed expected text

*** Test Cases ***
AI-Enhanced Alert Validation
    [Documentation]    Validate alert box content, analyze with AI, and auto-log bug in Jira if mismatch.

    Open Browser    ${URL}    chrome
    Maximize Browser Window

    # Hide the sticky footer ad
    Execute JavaScript    document.getElementById('fixedban').style.display='none';

    # Scroll and trigger alert
    Scroll Element Into View    id=alertButton
    Click Button    id=alertButton

    # ✅ Capture Alert Text using AIHelper
    ${alert_text}=    Get Alert Text From Browser
    Log To Console    \n[AI] Alert Text: ${alert_text}

    # ✅ Summarize for quick validation
    ${summary}=       Summarize Text    ${alert_text}
    Log To Console    [AI] Summary: ${summary}

#    # ✅ Translate to Arabic
#    ${translation}=   Translate Text    ${alert_text}    ar
#    Log To Console    [AI] Arabic Translation: ${translation}

    # ✅ AI-Generated test step
    ${suggested_step}=    Generate Test Step    Create a test step for accepting a warning alert
    Log To Console    [AI] Suggested Step: ${suggested_step}

    # ✅ AI-Powered Bug Report (with Jira + File)
    ${bug_report}=    Generate Bug Report    Alert Validation    ${alert_text}    ${EXPECTED_TEXT}
    Log To Console    ${bug_report}

    # ✅ Accept the alert
    Handle Alert    action=ACCEPT
    Close Browser
