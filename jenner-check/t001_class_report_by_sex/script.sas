/* utl-tables-to-specific-excel-cells - Solution A core logic
   Stack two subsets of sashelp.class by sex for side-by-side comparison.
   Roger DeAngelis demonstrates stacking PROC REPORT output for male
   and female students on the same sheet. This exercises the same
   PROC REPORT logic with WHERE statement filtering. */

title 'Male Students';
proc report data=sashelp.class(keep= name sex age) missing nowd;
    where sex='M';
run;quit;

title 'Female Students';
proc report data=sashelp.class(keep= name sex age) missing nowd;
    where sex='F';
run;quit;

title;
