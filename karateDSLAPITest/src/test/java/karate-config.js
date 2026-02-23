function fn() { 
var env = karate.env; // get system property 'karate.env' karate.log('karate.env system property was:', env); 
if (!env) { 
env = 'dev'; 
} 

var config = { 
env: env, 
myVarName: 'hello karate',
baseUrl: 'https://tms-dev.valorpaytech.com:4430',
//baseUrl: 'https://vpuat.valorpaytech.com',
TokenId:'eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjozOTc0NiwidXNlcl90eXBlX2lkIjoxLCJwZXJtaXNzaW9ucyI6WyJtb2R1bGVzOioiLCJ1c2VyOmFkbWluIl0sInNlc3Npb25faWQiOiI1NjU4MTg1ZS0xNGZjLTQ2NDktYjM1YS1jNDE0OTMyMDVjYjQiLCJjdXN0X2lkIjoyMDYsImlzX29wZXJhdG9yX2FkbWluIjowLCJpYXQiOjE3NzE2ODM3NDgsImV4cCI6MTc3MTc3MDE0OH0.ej_qwKu-Tifl1UT7vBWZEHlJmiXyFtEADB475ndiox4SKdgR-UcXrxDPdUsWaPuieg-qcG2Da4vYXoNGk4bkbXQ7SCiU-Dxrm_jowuuwwyMR4e62wmucquXCaCYgdz3JWXmC2Uv43jPq_qu0z2DI7sYFCaYVz88JXhmizqQmB9xxSu-QN_DFfTunxBbh2Vg_XSP3nN2TPiFE1jqzeIYR7CfQN4eGxcnv_OP7Z3hDUIzje_19a3QGRT4ursB9GVZuv56dPoVmr5JPsX0y1NdUPq4KNnb6XZoZWV8MHqGbINUTV2Msm-M47uoYGX_R0LNi_6wWpxydgUChQcam7MbA_Q'



}
karate.configure('report', { showLog: false, showAllSteps: false });
if (env == 'uat') { 
// customize 
// e.g. config.foo = 'bar'; 
} else if (env == 'e2e') { 
// customize 
} 
return config; 
}