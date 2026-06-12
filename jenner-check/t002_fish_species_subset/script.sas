/* utl-tables-to-specific-excel-cells - Solution B data prep
   Filter fish data to four species for separate Excel grid regions.
   Roger DeAngelis uses this pattern to place each species subset
   into a specific row/column position using R XLConnect.
   Mock data mirrors the sashelp.fish structure the repo uses. */

options validvarname=upcase;
data sasfish;
  length species $10;
  input species $ weight height width;
  datalines;
Parkki   200 28.6 9.1
Parkki   300 37.5 11.0
Parkki   150 24.1 7.8
Pike     700 59.3 8.0
Pike     900 64.5 9.0
Pike    1100 71.2 10.2
Smelt     9.8 11.5 1.4
Smelt    10.5 12.3 1.5
Smelt    11.0 13.0 1.6
Whitefish 270 32.5 8.9
Whitefish 300 35.0 9.3
Whitefish 350 38.0 10.1
;
run;

data have;
  set sasfish (keep=species weight height width
      where=(species in ('Parkki' ,'Pike' ,'Smelt' ,'Whitefish')));
run;quit;

proc print data=have;
  title 'Fish species selected for Excel grid layout';
run;quit;

title;
