/*CH-5*/
%macro CH5(x=);
	proc reg data=datainput;
		MODEL PORT&x=MKT SMB HML PMO SKW;
	run;
%mend;

%CH5(x=9)


/*CH-4*/
%macro CH4 (x=);
	proc reg data=datainput;
		MODEL PORT&x=MKT SMB PMO SKW;
	run;
%mend;

%CH4(x=9)


/*单纯回归偏度*/
%macro getsimplereg (x=);
	proc reg data=datainput;
		MODEL PORT&x=SKW;
	run;
%mend;

%getsimplereg(x=9)

/*市场数据回归*/
proc reg data=datainput3;
	MODEL mret=mskw;
run;
/*描述性统计*/
proc means data=datainput n mean std min max;
	var MKT SMB HML PMO SKW;
	output out=x;
run;
/*相关性检验*/
PROC CORR DATA = datainput;
VAR MKT SMB HML PMO SKW;
run;
