options obs=100;

*** .CSV output file from the REDCap API (upstream: PROC HTTP OUT=my_out) ***;
filename my_out "redcap_export.csv";

*** Seed a representative REDCap flat export so this bundle is self-contained. ***;
*** Upstream this file is produced by the PROC HTTP call to the REDCap API. ***;
data _null_;
  file my_out;
  put "record_id,redcap_event_name,age,sex,visit_date,demographics_complete";
  put "1,baseline_arm_1,34,1,2020-01-15,2";
  put "2,baseline_arm_1,52,2,2020-01-18,2";
  put "3,baseline_arm_1,28,2,2020-02-03,1";
  put "4,followup_arm_1,34,1,2020-07-15,2";
  put "5,followup_arm_1,52,2,2020-07-20,0";
run;
