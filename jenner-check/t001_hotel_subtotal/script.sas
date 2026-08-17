data Hotel;
	input roomno 1-4 guest checkin_month checkin_day  checkin_year  checkout_month checkout_day checkout_year internet_use $ days_use roomtype $53-68 rate ;
	label roomno = 'room number'
		  guest = 'number of guests'
		  checkin_month = 'check-in month'
		  checkin_day = 'day'
		  checkin_year = 'year'
		  checkout_month = 'check-out month'
		  checkout_day = 'day out'
		  checkout_year = 'year out'
		  internet_use = 'use of wireless Internet service'
		  days_use = 'number of days of Internet use'
		  roomtype = 'room type'
		  rate = 'room rate';
	datalines;
211    3    2  7  2014    2  11  2014    NO         Deluxe Suite    295
214    2    2  2  2014    2  12  2014    NO         Basic no view    75
216    4    2  2  2014    2  13  2014    NO         Suite           255
220    5    2  3  2014    2  12  2014    YES    2    Basic w/view   155
221    3    2  3  2014    2  12  2014    NO         Luxury          195
223    5    2  7  2014    2  13  2014    NO         Suite           255
238    4    1  31  2014    2  13  2014    YES    10    Basic w/view 155
241    1    2  1  2014    2  13  2014    YES    3    Luxury         195
244    5    2  3  2014    2  12  2014    YES    9    Deluxe Suite   295
247    4    2  7  2014    2  11  2014    YES    4    Basic no view   75
248    4    2  8  2014    2  13  2014    YES    5    Basic no view   75
253    3    2  2  2014    2  12  2014    YES    7    Suite          255
255    5    2  8  2014    2  13  2014    NO         Basic w/view    155
270    1    2  4  2014    2  12  2014    NO         Deluxe Suite    295
272    2    2  2  2014    2  11  2014    YES    7    Suite          255
;
run;

PROC PRINT data=Hotel;
run;
data hotel2;
  set Hotel;
  check_in_date = catx("/",checkin_month,checkin_day,checkin_year);
  check_out_date = catx("/",checkout_month,checkout_day,checkout_year);
  drop checkin_month checkin_day checkin_year checkout_month checkout_day checkout_year;
run;

data hotel3;
   set hotel2;
   checkin_date = input(check_in_date,anydtdte32.);
   *Date= INPUT(DateString, anydtdte32.);
   checkout_date = input(check_out_date,anydtdte32.);
   drop check_out_date check_in_date;
   format checkout_date mmddyy8. checkin_date mmddyy8. ;
run;

data hotel4;
   set hotel3;
   if  days_use=1 & guest=1 then
      do;
         subtotal = (rate*(checkout_date - checkin_date)) + 9.95;
      end;
	if  days_use=1 & guest>1 then
      do;
         subtotal = (rate*(checkout_date - checkin_date)) + 9.95 +  (10*(guest-1));
      end;
   else if days_use>1 & guest=1  then
      do;
         subtotal = rate*(checkout_date - checkin_date) + 9.95 + ((days_use-1)*4.95);
      end;
   else if  days_use>1 & guest>1 then
      do;
         subtotal = rate*(checkout_date - checkin_date) + 9.95 + ((days_use-1)*4.95) + (10*(guest-1));
       end;
    else if  missing(days_use) & guest=1 then
      do;
         subtotal = rate*(checkout_date - checkin_date) ;
       end;
   else if  missing(days_use) & guest>1 then
      do;
         subtotal = rate*(checkout_date - checkin_date) +(10*(guest-1));
       end;
run;

proc print data=hotel4;
   title 'HOTEL  Dataset with subtotal';
run;

data hotel5;
   set hotel4;
   retain total_value 0;
   total_value =  (subtotal * 0.0775) + subtotal;
   total_value = round(total_value,0.01);
run;
proc print data=hotel5 ;
   title 'HOTEL Dataset with total';
run;
