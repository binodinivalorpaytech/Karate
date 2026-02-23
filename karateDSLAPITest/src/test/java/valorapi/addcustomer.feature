Feature: Verify the sale transaction

Background:
* url 'https://demo.valorpaytech.com'

* def requestPayload =
"""
{
  "customer_name": "Meelvin",
  "company_name": "Home Centers",
  "customer_phone": "6329160161",
  "customer_email": "CatherinePElliot@dayrep.com"
}
"""

Scenario: Call the discover url

Given path '/api/valor-vault/addcustomer'
And header Accept = 'application/json'
#And header appid ='Vw7RdW6IPmRH4Z2feCE8Pp1iqeahSonN'
And header Content-Type = 'application/json'
And header Authorization = 'Bearer '+ TokenId
And request requestPayload
When method post
Then status 400
* print response