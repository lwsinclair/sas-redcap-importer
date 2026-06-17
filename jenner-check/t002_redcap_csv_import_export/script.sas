/* Step 3 of sas_redcap_importer.sas — read the exported REDCap CSV and save it.
   Upstream pastes the REDCap Data Export Tool's generated DATA step here, then
   changes INFILE to the PROC HTTP OUT= file and FIRSTOBS=1 -> FIRSTOBS=2 to skip
   the header row. The INFILE options (DELIMITER=',' MISSOVER DSD LRECL=32767
   FIRSTOBS=2), the removeOldFile macro, and the final export libname step are
   kept as in the upstream program; the informat/format "..." placeholders are
   filled in for a representative REDCap export. */

%macro removeOldFile(bye);
  %if %sysfunc(exist(&bye.)) %then %do; proc delete data=&bye.; run; %end;
%mend removeOldFile;
%removeOldFile(work.redcap);

data REDCAP;
	%let _EFIERR_ = 0;
	infile my_out delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;
		informat record_id best32. ;
		informat redcap_event_name $20. ;
		informat age best32. ;
		informat sex best32. ;
		informat visit_date yymmdd10. ;
		informat demographics_complete best32. ;
		format record_id best12. ;
		format redcap_event_name $20. ;
		format age best12. ;
		format sex best12. ;
		format visit_date yymmdd10. ;
		format demographics_complete best12. ;
	input
		record_id
		redcap_event_name $
		age
		sex
		visit_date
		demographics_complete
	;
run;

/* Create dataset for other programs to access (final step, upstream). */
libname export "datasets";
data export.redcap;
	set redcap;
run;

proc print data=export.redcap noobs; run;
proc freq data=export.redcap; tables demographics_complete; run;
