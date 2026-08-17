data Earthquake;
	infile datalines dsd;
	input Year Month Day State :$20. Magnitude;
	datalines;
1857,1,9,California,7.9
1906,4,18,California,7.8
1892,2,24,California,7.8
1964,3,28,Alaska,9.2
1965,2,4,Alaska,8.7
1957,3,9,Alaska,8.6
2002,11,3,Alaska,7.9
2003,7,15,Alaska,6.8
2004,8,2,California,5.9
2005,6,17,Alaska,6.1
2006,3,22,California,5.4
2007,9,10,Alaska,7.2
2008,5,12,California,5.8
2009,4,4,Alaska,6.4
2010,1,10,California,6.0
2011,3,10,Alaska,6.9
2011,10,23,California,5.2
2003,12,5,Alaska,6.0
;
run;

data top2state;
set Earthquake;
if state = 'California' OR state = 'Alaska'  then output top2state;

proc print data=top2state;
run;

proc sort data=Work.top2state;;
 by state;
run;

proc means data= Work.top2state n mean stddev min p25 median p75 max maxdec= 2;
 by State;
 var Magnitude ;
 title 'Summary Statistics of Top 2 States';
run;

proc means data= Earthquake n mean stddev min p25 median p75 max maxdec= 2;
  where 2001< Year <2012;
  class year state;
  var Magnitude;
  title 'Summary Statistics from 2002 to 2011';
run;

proc sort data=Work.Earthquake;;
 by Year;
run;
proc means data= Work.Earthquake n mean stddev min p25 median p75 max maxdec= 2;
 where 2001 < Year < 2012;
 by Year;
 class State;
 var Magnitude;
 title 'Separate Table Summary Statistics from 2002 to 2011';
run;

/*Question D */
proc Tabulate data = Earthquake;
	class Year state;
	var Magnitude;
	Table Year*(Magnitude),state*(mean median stddev min max p25 p75);
	where Year >= 2002 AND Year <= 2011;
	title 'State wise Earthquake data for different years';
run;

*Question e;

proc sort data= Work.Earthquake;
 by state Year;
run;

proc means data= Work.Earthquake mean maxdec= 2 noprint;
 class year;
 by state;
 var Magnitude;
 output out=means
  		mean= AvgMagnitude;
run;

proc print data=means;
title 'Average Magnitude by State and Year';
run;

*question F;
proc ttest data=top2state alpha = 0.05;
 class state;
 var Magnitude;
 run;
