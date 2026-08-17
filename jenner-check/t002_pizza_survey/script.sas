 /**********************************************************************
 *   PRODUCT:   SAS
 *   VERSION:   9.4
 *   CREATOR:   External File Interface
 *   DATE:      07SEP20
 *   DESC:      Generated SAS Datastep Code
 *   TEMPLATE SOURCE:  (None Specified.)
 ***********************************************************************/
    data WORK.PIZZA1    ;
       infile datalines dsd missover;
       informat SurveyNum best32. ;
       informat Arugula best32. ;
       informat PineNut best32. ;
       informat Squash best32. ;
       informat Shrimp best32. ;
       informat Eggplant best32. ;
       format SurveyNum best32. ;
       format Arugula best32. ;
       format PineNut best32. ;
       format Squash best32. ;
       format Shrimp best32. ;
       format Eggplant best32. ;
    input
                SurveyNum
                Arugula
                PineNut
                Squash
                Shrimp
                Eggplant
    ;
    datalines;
0101,1,3,3,,
0102,5,4,2,,
0103,4,2,5,,
0104,5,3,2,,
0105,3,5,5,,
0106,2,3,1,,
0107,2,5,5,,
0108,1,3,1,,
0109,4,3,3,,
0110,2,2,5,,
0201,4,2,5,,
0202,3,1,2,,
0203,3,2,5,,
0204,1,5,4,,
0205,3,2,1,,
;
    run;
PROC PRINT data=Work.PIZZA1;
TITLE "Pizza dataset with correct datatype";
RUN;
Proc Means Data=Work.Pizza1 Mean;
Var Arugula PineNut Squash Shrimp Eggplant  ;
Run;
proc contents data=Work.PIZZA1;
title 'Contents of Pizza Dataset';
run;
