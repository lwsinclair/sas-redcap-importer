/* Step 1 of sas_redcap_importer.sas — build the REDCap API request body.
   The %NRStr macro quoting and the &mytoken substitution are kept exactly as
   in the upstream program; only the output path was made local so the
   generated request string is observable. */

data _null_ ;
	file my_in ;
	put "%NRStr(token=)&mytoken%NRStr(&content=record&type=flat&format=csv)&";
run;

/* Read the generated request body back so its contents are visible. */
data params;
	infile my_in lrecl=400 truncover;
	length request $400;
	input request $400.;
run;

proc print data=params noobs; var request; run;
