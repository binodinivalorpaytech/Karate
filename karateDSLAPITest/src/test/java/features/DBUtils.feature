Feature: Get OTP from DB and Register
* print data
Scenario: Fetch OTP and Call Register API

    * def DBUtils = Java.type('utils.DBUtils')
    * def db = new DBUtils(dbUrl, dbUser, dbPassword)

    * def query =
    """
    select otp
    from uat_portal.registration
    where app_id = 'ac87ca8d-17b4-4257-bea6-b751c71acf02'
    order by otp_send_at desc
    limit 1
    """

    * def result = db.readRows(query)
    * print result

    * def latestOtp = result[0].otp
    * print 'Latest OTP from DB:', latestOtp

    * db.close()

    Given url 'https://vpuat.valorpaytech.com'
    And path '/api/mobileAPI/register'
    And header Content-Type = 'application/json'

    And request
    """
    {
      otp: #(latestOtp),
      sessionKey: #(session_key),
      appId: 'ac87ca8d-17b4-4257-bea6-b751c71acf02'
    }
    """

    When method post
    Then status 200

    * print 'Register Response:', karate.pretty(response)