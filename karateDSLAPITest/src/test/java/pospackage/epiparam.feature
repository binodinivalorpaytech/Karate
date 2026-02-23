Feature: Param + App Download Flow

Scenario Outline: Complete End-to-End Flow
* print 'Executing for EPI:', epi
# ===============================
# 1️ First API - PARAM REQUEST
# ===============================
Given url baseUrl
And path '/1.0.0/param/'
And param epi = '<epi>'
And param action = 'REQUEST'
And param did = 'auto'
And header Accept = 'application/json'
When method get
Then status 200
* def appPackageId = response.app_package_id
* print appPackageId

# ===============================
# 2️ Second API - APP DOWNLOAD
# ===============================
Given url baseUrl
And path '/1.0.0/app/'
And param epi = '<epi>'
And param action = 'DOWNLOAD'
And param pkgid = appPackageId
And header Accept = 'application/json'
And header Content-Type = 'application/json'
* def requestPayload =
"""
{
  "SERIAL_NO": "#(SERIAL_NO)",
  "KERNEL": "#(KERNEL)",
  "CLS_KERNEL": "#(CLS_KERNEL)",
  "EMV_KERNEL": "#(EMV_KERNEL)",
  "BIOS": "#(BIOS)",
  "ROOTFS": "#(ROOTFS)",
  "BOOT_ULD": "#(BOOT_ULD)",
  "DEVICE_MODEL": "#(DEVICE_MODEL)",
  "APP_VERSION": "#(APP_VERSION)",
  "EPI_ID": "#(EPI_ID)",
  "REBOOT_DATE_TIME": "#(REBOOT_DATE_TIME)",
  "MEDIA": "#(MEDIA)",
  "SIGNAL": "#(SIGNAL)",
  "DEVICE_NAME": "#(DEVICE_NAME)",
  "DEVICE_TYPE": "#(DEVICE_TYPE)",
  "BATTERY_PERCENT": "#(BATTERY_PERCENT)",
  "BATTERY_STATUS": "#(BATTERY_STATUS)",
  "DISK_TOTAL_SIZE": "#(DISK_TOTAL_SIZE)",
  "DISK_USED_SIZE": "#(DISK_USED_SIZE)",
  "RAM_TOTAL_SIZE": "#(RAM_TOTAL_SIZE)",
  "RAM_USED_SIZE": "#(RAM_USED_SIZE)",
  "PINPAD_STATE": "#(PINPAD_STATE)",
  "SERVICE": "DOWNLOAD"
}
"""
And request requestPayload
When method post
Then status 200
* print response
# ===============================
# 3️ Third API - PARAM DONE
# ===============================
Given url baseUrl
And path '/1.0.0/param/'
And param epi = '<epi>'
And param action = 'DONE'
And param pkgid = 'auto'
And header Accept = 'application/json'
When method get
Then status 200
* print karate.pretty(response)
# ===============================
# 4️ Fourth API - APP DOWNLOAD (Hardcoded EMV + Empty PINPAD)
# ===============================
Given url baseUrl
And path '/1.0.0/app/'
And param epi = '<epi>'
And param action = 'DOWNLOAD'
And param pkgid = appPackageId
And header Accept = 'application/json'
And header Content-Type = 'application/json'
* def requestPayload =
"""
{
  "SERIAL_NO": "#(SERIAL_NO)",
  "KERNEL": "#(KERNEL)",
  "CLS_KERNEL": "#(CLS_KERNEL)",
  "EMV_KERNEL": "VRA014-20190917",
  "BIOS": "#(BIOS)",
  "ROOTFS": "#(ROOTFS)",
  "BOOT_ULD": "#(BOOT_ULD)",
  "DEVICE_MODEL": "#(DEVICE_MODEL)",
  "APP_VERSION": "#(APP_VERSION)",
  "EPI_ID": "#(EPI_ID)",
  "REBOOT_DATE_TIME": "#(REBOOT_DATE_TIME)",
  "MEDIA": "#(MEDIA)",
  "SIGNAL": "#(SIGNAL)",
  "DEVICE_NAME": "#(DEVICE_NAME)",
  "DEVICE_TYPE": "#(DEVICE_TYPE)",
  "BATTERY_PERCENT": "#(BATTERY_PERCENT)",
  "BATTERY_STATUS": "#(BATTERY_STATUS)",
  "DISK_TOTAL_SIZE": "#(DISK_TOTAL_SIZE)",
  "DISK_USED_SIZE": "#(DISK_USED_SIZE)",
  "RAM_TOTAL_SIZE": "#(RAM_TOTAL_SIZE)",
  "RAM_USED_SIZE": "#(RAM_USED_SIZE)",
  "PINPAD_STATE": "",
  "SERVICE": "DOWNLOAD"
}
"""
And request requestPayload
When method post
Then status 200
* print karate.pretty(response)

# ===============================
# 5️ Fifth API - PARAM DONE
# ===============================
Given url baseUrl
And path '/1.0.0/param/'
And param epi = '<epi>'
And param action = 'DONE'
And param pkgid = 'auto'
And header Accept = 'application/json'
When method get
Then status 200
* print karate.pretty(response)

Examples:
| read('classpath:testData/ParamOutline.csv') |