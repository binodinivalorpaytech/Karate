Feature: ResentOTP API call

Background:
* url 'https://vpuat.valorpaytech.com'
* def requestPayload =
"""
{
  "username": "Binodinimer",
  "appId": "ac87ca8d-17b4-4257-bea6-b751c71acf02"

}
"""
Scenario:Call the discover url
Given path '/api/mobileAPI/resendOtp'
And request requestPayload
And header Authorization = 'Bearer ' + TokenId
When method post
Then status 200
* print response

