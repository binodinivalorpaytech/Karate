Feature: Get API feature Usermanagement

Scenario:get user management details

#Given Header Cookie 'accessToken '+ TokenId 
Given url baseUrl
And path 'api/user-management/user-modules/39746'
And header Content-Type = 'application/json'
#And header Authorization = 'Bearer ' + token
And header Authorization = 'Bearer '+ TokenId
When method get
Then status 200
Then match response.data.records.available_modules[*].module_desc contains 'Transactions'

* def modules = response.data.records.available_modules
* print modules

* def firstModule = response.data.records.available_modules[0].module_desc
* print firstModule

#* def deviceAdmin = response.data.records.available_modules[?(@.mod_id == 5)]
#* print deviceAdmin

* def selectedCount = response.data.records.selected_modules.length
* print selectedCount

* def navRecord = response.data.records.navigation_records['1']
* print navRecord.Module_Desc


