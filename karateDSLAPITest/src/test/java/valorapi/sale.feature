Feature: Verify the sale transaction

Background:
* url 'https://securelink-staging.valorpaytech.com:4430'

* def requestPayload =
"""
{
  "appid": "QWizN3u0poN5Wrb4GaKAqAp63EvKkZRK",
  "appkey": "lo196Pj5Vw1pScye3iq8z2WdSOTcNGVD",
  "epi": "2319923425",
  "txn_type": "sale",
  "token": "3D97D58D65F905E67622E7E6D98D0D5BDA37842A",
  "amount": 20,
  "ecomm_channel": "passagejs",
  "invoicenumber": "inv0001",
  "orderdescription": "king size bed 10x12",
  "surchargeAmount": 1,
  "surchargeIndicator": 1,
  "address1": "2 Jericho Plz",
  "city": "Jericho",
  "state": "NY",
  "shipping_country": "US",
  "billing_country": "US",
  "zip": "50001",
  "customer_email": "0",
  "customer_sms": "1",
  "merchant_email": "0",
  "tax_amount": "1.02"
}
"""

Scenario: Call the discover url

Given path '/?sale'
And header Accept = 'application/json'
And header Content-Type = 'application/json'
And request requestPayload
When method post
Then status 200
* print response