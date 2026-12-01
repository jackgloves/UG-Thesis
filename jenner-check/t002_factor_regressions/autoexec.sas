/* cap input rows for the captured run */
options obs=100;

/* stand-in for the Excel sheets the script imports: monthly factor returns and a 9th portfolio */
data datainput;
  do t=1 to 40;
    MKT = round(0.02*sin(t*1.3) + 0.01*cos(t*0.7), 0.0001);
    SMB = round(0.015*cos(t*0.9) + 0.005*sin(t*2.1), 0.0001);
    HML = round(0.012*sin(t*0.5) - 0.006*cos(t*1.7), 0.0001);
    PMO = round(0.010*cos(t*1.9) + 0.004*sin(t*0.3), 0.0001);
    SKW = round(0.008*sin(t*2.3) + 0.006*cos(t*1.1), 0.0001);
    PORT9 = round(0.9*MKT + 0.4*SMB - 0.2*HML + 0.3*PMO + 0.5*SKW + 0.003*sin(t*3.7), 0.0001);
    output;
  end;
  drop t;
run;

data datainput3;
  do t=1 to 40;
    mskw = round(0.05*sin(t*0.8) + 0.02*cos(t*2.2), 0.0001);
    mret = round(0.01*sin(t*0.6) + 0.3*mskw + 0.004*cos(t*1.4), 0.0001);
    output;
  end;
  drop t;
run;
