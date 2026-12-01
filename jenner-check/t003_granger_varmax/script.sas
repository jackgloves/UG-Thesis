/*格兰杰因果检验*/
proc varmax data=datainput3;
	model mret=mskw / p=1;
	causal group1=(mret) group2=(mskw);
	causal group1=(mskw) group2=(mret);
run;
