data swineflu;
	input fcid 1-13 fccid 14-27 country $28-60 fcd yymmdd10. april 79-88 may 89-98 june 99-108 july 109-118 august 119-128 lrd 129-144 fddid 145-154 fdcid 155-168 cdf yymmdd10.;
	format fcd yymmdd10. cdf yymmdd10.;
	datalines;
137          3.35          Afghanistan                      2009-07-08                                                32        32              99        5.33          2009-10-30                                                                             1         16
154          2.43          Albania                          2009-07-22                                                3         13                                                                                                                                        
99           6.04          Algeria                          2009-06-22                                      2         16        19              123       6.13          2009-11-30                                                                                       3
161          2.44          Andorra                          2009-06-29                                                1         1                                                                                                                                         
170          1.35          Anguilla                         2009-08-05                                                          1                                                                                                                                         
101          1.22          Antigua and Barbuda              2009-06-24                                      2         3         4                                                                                                                                         
28           5.03          Argentina                        2009-05-09                            100       1587      3056      5710            9         2.03          2009-06-15                                   26        165       465       538         593       613
122          1.24          Aruba                            2009-06-03                                                13        13                                                                                                                                        
29           4.02          Australia                        2009-05-09                            297       4090      22109     24949           11        4.01          2009-06-19                                   7         67        155       180         186       190
9            2.03          Austria                          2009-04-29                  1         1         15        153       192             100       3.24          2009-11-04                                                                                       3
163          2.46          Azerbaijan                       2009-07-31                                                2         2               108       3.3           2009-11-13                                                                                       2
59           1.11          Bahamas                          2009-06-01                            1         6         29        29              86        1.16          2009-10-16                                                                             4         4
48           3.12          Bahrain                          2009-05-27                            1         15        123       148             68        5.27          2009-09-02                                                       1         3           6         7
96           3.26          Bangladesh                       2009-06-22                                      1         30        32              72        5.28          2009-09-04                                                                 4           6         6
68           1.14          Barbados                         2009-06-05                                      10        23        39              81        1.14          2009-10-02                                                                 1           3         3
;
run;

data swineflu2;
	input fcid 1-13 fccid 14-27 county $28-60 fcd yymmdd10. april 79-88 may 89-98 june 99-108 july 109-118 august 119-128 lrd 129-144 fddid 145-154 fdcid 155-168 cdf yymmdd10.;
	format fcd yymmdd10. cdf yymmdd10.;
	label fcid = 'ID for sorting by first case date'
		  fccid = 'ID  for sorting by first case date within a continent'
		  country = 'Country'
		  fcd = 'Date of first case reported'
		  april = 'April'
		  may = 'May'
		  june = 'June'
		  july = 'July'
		  august = 'August'
		  lrd = 'Last reported cumulative number of cases reported'
		  fddid = 'ID for sorting by first death date'
		  fdcid = 'ID for sorting by first death date within a continent'
		  cdf = 'Date of first death';
	datalines;
137          3.35          Afghanistan                      2009-07-08                                                32        32              99        5.33          2009-10-30                                                                             1         16
154          2.43          Albania                          2009-07-22                                                3         13                                                                                                                                        
99           6.04          Algeria                          2009-06-22                                      2         16        19              123       6.13          2009-11-30                                                                                       3
161          2.44          Andorra                          2009-06-29                                                1         1                                                                                                                                         
170          1.35          Anguilla                         2009-08-05                                                          1                                                                                                                                         
101          1.22          Antigua and Barbuda              2009-06-24                                      2         3         4                                                                                                                                         
28           5.03          Argentina                        2009-05-09                            100       1587      3056      5710            9         2.03          2009-06-15                                   26        165       465       538         593       613
122          1.24          Aruba                            2009-06-03                                                13        13                                                                                                                                        
29           4.02          Australia                        2009-05-09                            297       4090      22109     24949           11        4.01          2009-06-19                                   7         67        155       180         186       190
9            2.03          Austria                          2009-04-29                  1         1         15        153       192             100       3.24          2009-11-04                                                                                       3
163          2.46          Azerbaijan                       2009-07-31                                                2         2               108       3.3           2009-11-13                                                                                       2
59           1.11          Bahamas                          2009-06-01                            1         6         29        29              86        1.16          2009-10-16                                                                             4         4
48           3.12          Bahrain                          2009-05-27                            1         15        123       148             68        5.27          2009-09-02                                                       1         3           6         7
96           3.26          Bangladesh                       2009-06-22                                      1         30        32              72        5.28          2009-09-04                                                                 4           6         6
68           1.14          Barbados                         2009-06-05                                      10        23        39              81        1.14          2009-10-02                                                                 1           3         3
;
run;
PROC PRINT data=swineflu2;
proc contents data=swineflu2;
title 'Contents of Swine Flu Dataset';
run;
data swineflu3;
	input fcid 1-13 fccid 14-27 county $28-60 fcd yymmdd10. april 79-88 may 89-98 june 99-108 july 109-118 august 119-128 lrd 129-144 fddid 145-154 fdcid 155-168 cdf yymmdd10.;
	format fcd yymmdd10. cdf yymmdd10.;
	datalines;
137          3.35          Afghanistan                      2009-07-08                                                32        32              99        5.33          2009-10-30                                                                             1         16
154          2.43          Albania                          2009-07-22                                                3         13                                                                                                                                        
99           6.04          Algeria                          2009-06-22                                      2         16        19              123       6.13          2009-11-30                                                                                       3
161          2.44          Andorra                          2009-06-29                                                1         1                                                                                                                                         
170          1.35          Anguilla                         2009-08-05                                                          1                                                                                                                                         
101          1.22          Antigua and Barbuda              2009-06-24                                      2         3         4                                                                                                                                         
28           5.03          Argentina                        2009-05-09                            100       1587      3056      5710            9         2.03          2009-06-15                                   26        165       465       538         593       613
122          1.24          Aruba                            2009-06-03                                                13        13                                                                                                                                        
29           4.02          Australia                        2009-05-09                            297       4090      22109     24949           11        4.01          2009-06-19                                   7         67        155       180         186       190
9            2.03          Austria                          2009-04-29                  1         1         15        153       192             100       3.24          2009-11-04                                                                                       3
163          2.46          Azerbaijan                       2009-07-31                                                2         2               108       3.3           2009-11-13                                                                                       2
59           1.11          Bahamas                          2009-06-01                            1         6         29        29              86        1.16          2009-10-16                                                                             4         4
48           3.12          Bahrain                          2009-05-27                            1         15        123       148             68        5.27          2009-09-02                                                       1         3           6         7
96           3.26          Bangladesh                       2009-06-22                                      1         30        32              72        5.28          2009-09-04                                                                 4           6         6
68           1.14          Barbados                         2009-06-05                                      10        23        39              81        1.14          2009-10-02                                                                 1           3         3
;
run;
PROC PRINT data=swineflu3;
title 'Contents of Swine Flu Dataset without Label';
run;
