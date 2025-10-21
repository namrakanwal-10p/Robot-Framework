*** Settings ***
Library            SeleniumLibrary
Resource          ../../resources/CommonFunctionality.robot
Resource         ../../resources/WebsiteKeyword.robot


*** Test Cases ***
Select birth date from date picker
  [Documentation]  This case selects the date from date_picker
  [Tags]  Functional

    Start testcase for chrome
    Click on widget
    Scroll To Percentage    50    # Scroll down by 50% of the screen height
    Click on date Picker
    Wait Until Element Is Visible    ${Select_Date_field}
    Element Should Be Visible    ${Select_Date_field}    # Assertion to ensure date field is visible
    Select_Date_field
    Wait Until Element Is Visible    ${Select_month}
    Element Should Be Visible    ${Select_month}    # Assertion to ensure month field is visible
    Select month
    Scroll To Percentage    50    # Scroll down by another 50% of the screen height
    Click on month
    Wait Until Element Is Visible    ${Click_on_year}
    Element Should Be Visible    ${Click_on_year}    # Assertion to ensure year selection is visible
    Click on year
    Wait Until Element Is Visible    ${Select_year}
    Element Should Be Visible    ${Select_year}    # Assertion to ensure year field is visible
    Select year
    Finish testcase
