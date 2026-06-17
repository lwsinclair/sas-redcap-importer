options obs=100;

/* Text file for the API parameters that define the request sent to the REDCap
   API. Upstream wrote this to a Windows path; here it is a local file. */
filename my_in "api_parameter.txt";

/* Project- and user-specific token (upstream: %let mytoken = ###### ). */
%let mytoken = ABCDEF0123456789ABCDEF0123456789;
