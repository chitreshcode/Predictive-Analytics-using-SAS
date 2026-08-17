data reg_videogamesales_main;
	infile datalines dsd;
	input Platform :$8. Genre :$12. Rating :$5. Year_of_Release Global_Sales Critic_Score Critic_Count User_Score User_Count;
	datalines;
X360,Action,M,2008,7.01,89,45,8.2,320
PS2,Sports,E,2006,4.52,76,22,7.1,110
Wii,Sports,E,2007,20.15,80,60,7.5,450
DS,Puzzle,E,2005,2.31,68,15,6.8,60
PS3,Shooter,M,2009,9.44,90,70,8.8,900
X360,Racing,E10+,2007,3.12,72,30,7.0,150
GBA,Platform,E,2003,1.88,65,10,6.5,20
PC,Strategy,E10+,2004,0.95,74,25,7.3,80
GC,Fighting,E10+,2002,1.42,70,18,6.9,45
Wii,Misc,E,2008,5.60,60,12,6.0,95
PSP,Racing,E,2006,1.15,66,14,6.6,40
X360,Adventure,M,2010,3.87,83,50,7.9,300
PS2,Simulation,E,2004,2.05,58,9,5.9,35
DS,Action,E10+,2009,2.70,71,20,7.2,75
Wii,Sports,E,2009,12.30,78,40,7.6,260
PC,Shooter,M,2011,4.90,88,55,8.4,600
PS3,Action,M,2011,6.32,85,48,8.0,410
X360,Sports,E,2010,3.25,73,28,7.1,130
GC,Racing,E,2003,1.05,62,11,6.2,25
PSP,Puzzle,E,2007,0.80,55,8,6.1,18
;
run;

PROC FREQ DATA=reg_videogamesales_main;
    TABLE Platform*Genre*Rating;
RUN;

PROC PRINT DATA=reg_videogamesales_main;
RUN;

PROC CONTENTS DATA=reg_videogamesales_main;
RUN;

DATA sales;
  SET reg_videogamesales_main;

  *platforms = '';
  IF (Platform='X360') THEN x360 = 1 ;
   else x360=0;
  IF (Platform='PS2') THEN PS2 = 1;
   else PS2=0;
  IF (Platform='PSP') THEN PSP = 1;
  else PSP =0;
  IF (Platform='PS3') THEN PS3 = 1;
  else PS3 = 0;
  if (Platform='DS') THEN DS = 1;
  else DS = 0 ;
  if (Platform='GBA') THEN gba = 1;
  else gba= 0;
  if (Platform='GC') THEN gc = 1;else gc=0;
  if (Platform='PC') THEN pc=1;else pc=0;
  if (Platform='Wii') THEN wii=1;else wii=0;


  IF (Genre='Action') THEN action=1;else action =0;
   IF (Genre='Adventure') THEN adventure=1;else adventure =0;
  IF (Genre='Fighting') THEN fighting=1;else fighting=0;
  IF (Genre='Misc') THEN misc=1;else misc =0;
  IF (Genre='Platform') THEN platform = 1;else platform=0;
  IF (Genre='Puzzle') THEN puzzle=1;else puzzle=0;
  IF (Genre='Racing') THEN racing=1;else racing=0;
  IF (Genre='Strategy') THEN strategy=1;else strategy=0;
  IF (Genre='Shooter') THEN shooter=1;else shooter=0;
  IF (Genre='Simulation') THEN simulation=1;else simulation=0;
  IF (Genre='Sports') THEN sports=1;else sports=0;

  IF (rating='E10+') THEN e10=1;else e10=0;
  IF (rating='E') THEN e=1;else e=0;
  IF (rating='M') THEN m=1;else m=0;

  age = 2013 - Year_of_Release;
 run;

 proc reg data = Sales;
 model Global_sales =  Critic_Score Critic_Count User_Score User_Count x360 PS2 PSP PS3 DS gba gc pc wii action adventure
                       fighting misc puzzle racing strategy shooter simulation sports e10 e m age;
run;
quit;
