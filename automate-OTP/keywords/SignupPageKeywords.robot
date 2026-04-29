*** Settings ***
Library         SeleniumLibrary
Resource        CommonKeywords.robot

*** Keywords ***
user Signup to future skill platform with ${username}, ${password} ,${name}, ${surname},${telephone}
    CommonKeywords.Wait until element is ready then click element     xpath=//button[text()="สมัครสมาชิก"]
    CommonKeywords.Wait until element is ready then input text        name=email            ${username}
    CommonKeywords.Wait until element is ready then input text        name=firstName        ${name}
    CommonKeywords.Wait until element is ready then input text        name=lastName         ${surname}
    CommonKeywords.Wait until element is ready then input text        name=phoneNumber      ${telephone}
    CommonKeywords.Wait until element is ready then input text        name=newPassword      ${password}
    CommonKeywords.Wait until element is ready then input text        name=confirmPassword  ${password}
    CommonKeywords.Wait until element is ready then click element     xpath=//input[@type="checkbox"]
    CommonKeywords.Wait until element is ready then click element     xpath=//button[@type="submit" and text()="สมัครสมาชิก"]

future skill should display display validate login fail message as "${expected_message}"
   CommonKeywords.Wait until page contains element then verify text        ${expected_message}