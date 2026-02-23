Feature: Get API packagegetcall

Scenario:Get API packageGetcall

Given url baseUrl
And path '/1.0.0/param/?epi=2320124364&action=REQUEST&did=auto'
And header Content-Type = 'application/json'
When method get
Then status 200

