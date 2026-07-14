/* Banking Loan Delinquency pipeline (from grandmaster-01/Banking-Loan-Deliquency, Project_1.sas).
   The two PROC IMPORT steps that read CSVs from a local path are replaced here by
   equivalent inline DATA steps holding a 60-row sample of the project's own data,
   so the pipeline runs self-contained. All analysis below is the author's, unchanged. */

DATA Customer_Profiles;
    LENGTH Customer_ID $8 City $12 Account_Type $8;
    INFILE DATALINES DSD DLM=',';
    INPUT Customer_ID $ Age Income City $ Account_Type $ Account_Open_Year;
DATALINES;
C1000,59,24018,Delhi,Savings,2018
C1001,49,31302,Chennai,Savings,2018
C1002,35,87506,Chennai,Current,2008
C1003,63,61157,Chennai,Savings,2010
C1004,28,74917,Delhi,Savings,2015
C1005,41,112738,Delhi,Current,2007
C1006,59,116646,Chennai,Current,2012
C1007,39,103122,Hyderabad,Current,2007
C1008,43,44519,Hyderabad,Current,2018
C1009,31,116809,Mumbai,Current,2017
C1010,31,107487,Bangalore,Savings,2017
C1011,44,76819,Hyderabad,Current,2006
C1012,56,100910,Delhi,Savings,2017
C1013,60,140430,Hyderabad,Savings,2010
C1014,44,91324,Mumbai,Current,2020
C1015,23,25408,Mumbai,Current,2006
C1016,42,79379,Bangalore,Current,2012
C1017,22,45053,Hyderabad,Savings,2021
C1018,44,29446,Delhi,Current,2006
C1019,64,20922,Delhi,Current,2014
C1020,50,118723,Chennai,Current,2020
C1021,58,71356,Delhi,Current,2010
C1022,22,30789,Bangalore,Current,2006
C1023,41,117720,Bangalore,Savings,2006
C1024,53,86656,Delhi,Savings,2017
C1025,32,64028,Delhi,Savings,2019
C1026,42,84484,Chennai,Current,2006
C1027,64,52154,Delhi,Current,2011
C1028,45,102870,Chennai,Current,2007
C1029,47,22336,Chennai,Savings,2012
C1030,62,123677,Delhi,Current,2018
C1031,48,87779,Mumbai,Current,2011
C1032,36,39029,Mumbai,Current,2011
C1033,35,79201,Chennai,Savings,2005
C1034,64,52265,Delhi,Current,2021
C1035,23,122916,Mumbai,Savings,2013
C1036,57,132250,Delhi,Current,2017
C1037,27,136553,Delhi,Savings,2021
C1038,41,63872,Delhi,Savings,2014
C1039,29,66197,Hyderabad,Savings,2014
C1040,59,145733,Delhi,Current,2008
C1041,38,75180,Hyderabad,Current,2012
C1042,24,43710,Chennai,Savings,2018
C1043,45,49486,Mumbai,Savings,2018
C1044,34,91907,Mumbai,Current,2019
C1045,29,148876,Mumbai,Current,2008
C1046,46,91895,Mumbai,Savings,2017
C1047,22,84435,Mumbai,Current,2012
C1048,40,60631,Mumbai,Current,2016
C1049,48,149038,Mumbai,Current,2018
C1050,27,121532,Chennai,Current,2006
C1051,64,40103,Delhi,Savings,2006
C1052,28,84772,Bangalore,Current,2015
C1053,55,146108,Hyderabad,Current,2013
C1054,34,34382,Bangalore,Savings,2016
C1055,37,104291,Bangalore,Savings,2021
C1056,56,121195,Delhi,Current,2019
C1057,60,23756,Delhi,Current,2021
C1058,24,40609,Delhi,Current,2010
C1059,22,134074,Mumbai,Current,2021
;
RUN;

DATA Loan_Transactions;
    LENGTH Customer_ID $8;
    INFILE DATALINES DSD DLM=',';
    INPUT Customer_ID $ Loan_Amount Monthly_Installment Repayments_Missed Tenure;
DATALINES;
C1000,1489028,9707,0,36
C1001,1104326,19130,0,36
C1002,390912,26888,0,60
C1003,85903,6633,0,48
C1004,1302137,19304,0,48
C1005,662242,11269,2,24
C1006,562493,15778,0,12
C1007,1055489,9008,0,24
C1008,919446,17523,0,24
C1009,691593,29405,1,24
C1010,250753,20765,1,24
C1011,82101,5618,1,48
C1012,52775,27373,1,12
C1013,540399,22827,1,24
C1014,95619,2272,0,48
C1015,1350964,29586,4,24
C1016,462755,15007,0,36
C1017,115149,20157,0,24
C1018,76616,4547,0,24
C1019,796055,5164,1,60
C1020,1284215,23164,0,36
C1021,256903,16414,2,12
C1022,1329894,16327,0,24
C1023,1088218,17576,0,12
C1024,402365,2946,0,36
C1025,951311,16693,0,24
C1026,337623,29241,1,60
C1027,411309,18890,1,48
C1028,105863,17540,1,60
C1029,1271691,8719,1,60
C1030,545654,10435,0,48
C1031,827635,27081,0,48
C1032,763340,13350,1,48
C1033,1050460,24744,1,24
C1034,328495,26041,1,12
C1035,1233779,5590,0,12
C1036,297908,12064,1,48
C1037,881257,19576,0,60
C1038,1290579,19848,0,36
C1039,1373173,2390,0,48
C1040,651982,23999,0,60
C1041,983334,14668,0,60
C1042,750033,13569,1,24
C1043,963438,15029,1,24
C1044,794822,24490,0,12
C1045,619354,15107,1,12
C1046,184445,27248,1,36
C1047,453551,4560,1,36
C1048,991245,7867,2,36
C1049,619829,17284,0,36
C1050,1263705,3211,0,60
C1051,641271,11121,1,60
C1052,203837,3539,0,12
C1053,764647,27488,1,24
C1054,957179,19027,2,24
C1055,921535,10693,1,48
C1056,227597,10921,0,60
C1057,1085408,19667,1,36
C1058,528454,26064,2,36
C1059,1386286,12310,0,48
;
RUN;

/*Inspect Data */
PROC PRINT DATA=Customer_Profiles (OBS=10);
RUN;
PROC PRINT DATA=Loan_Transactions (OBS=10);
RUN;

/*Sort and Merge */
PROC SORT DATA=Customer_Profiles; BY Customer_ID;
RUN;
PROC SORT DATA=Loan_Transactions; BY Customer_ID;
RUN;

DATA Clean_Loan_Data;
    MERGE Customer_Profiles(IN=a) Loan_Transactions(IN=b);
    BY Customer_ID;
    IF a AND b;
RUN;


/* Create derived variables: Account_Age, Total_Liability. */
DATA Clean_Loan_Data;
    SET Clean_Loan_Data;

    /* Calculate Account_Age */
    Account_Age = YEAR(TODAY()) - Account_Open_Year;

    /* Convert Account_Age to Months */
    Account_Age_Months = Account_Age * 12;

    /* Total_Liability = Loan_Amount + Missed Payments */
    Total_Liability = Loan_Amount + (Monthly_Installment * Repayments_Missed);

    /* Delinquency Flag */
    IF Repayments_Missed >= 2 THEN Delinquency_Flag = 1;
    ELSE Delinquency_Flag = 0;
RUN;

/*Use PROC MEANS to analyze Loan_Amount and Installment trends by Income levels. */
PROC MEANS DATA=Clean_Loan_Data N MEAN MAXDEC=2;
    CLASS Income;
    VAR Loan_Amount Monthly_Installment;
RUN;


/* Use PROC SQL to find average and max EMI per region.*/
PROC SQL;
    SELECT City,
           AVG(Monthly_Installment) AS Avg_EMI,
           MAX(Monthly_Installment) AS Max_EMI
    FROM Clean_Loan_Data
    GROUP BY City;
QUIT;


/*Use PROC FREQ to classify Account_Type-wise delinquents.*/
PROC FREQ DATA=Clean_Loan_Data;
    TABLES Account_Type*Delinquency_Flag / NOCUM NOPERCENT;
RUN;


/* Apply PROC CORR between Income, Loan_Amount, EMI, and Delinquency. */
PROC CORR DATA=Clean_Loan_Data;
    VAR Income Loan_Amount Monthly_Installment Delinquency_Flag;
RUN;


/* Use PROC LOGISTIC to predict Delinquency_Flag using age, income, and loan info. */
PROC LOGISTIC DATA=Clean_Loan_Data;
    MODEL Delinquency_Flag(event='1') = Age Income Loan_Amount Monthly_Installment;
RUN;


/* Apply PROC TRANSPOSE to restructure EMI amounts by month.*/
PROC TRANSPOSE DATA=Clean_Loan_Data
    OUT=EMI_Reshaped
    PREFIX=EMI_;
    BY Customer_ID;
    ID Account_Age_Months;
    VAR Monthly_Installment;
RUN;
