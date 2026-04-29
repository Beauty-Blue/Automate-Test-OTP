*** Settings ***
Library         SeleniumLibrary
Resource        ../keywords/SignupPageKeywords.robot
Resource        ../keywords/OtpPageKeywords.robot
Resource        ../keywords/HomePageKeywordsOTP.robot
Variables       ../resources/config/config.yaml
Variables       ../resources/testdata/signupdata.yaml

Suite Setup        Open Browser    ${baseUrl}    chrome


*** Test Cases ***
As a user, I want to signup success and get otp
    When user Signup to future skill platform with ${emailsignup}, ${new_password} ,${firstName}, ${lastName},${telephone}
    Then future skill should display otp page and display message as "ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์"



*** Keywords ***
future skill should display otp page and display message as "${expected_message}"
    Wait Until Page Contains    ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์
    Page Should Contain    ${expected_message}
    Log    OTP page loaded successfully with message: ${expected_message}
    
    
