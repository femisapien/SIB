%out=VerifyRSICondition(rsi_series,condtype,p,ndays)
%long
long=VerifyRSICondition(rsitemp,4,75,80);

%short
short=VerifyRSICondition(rsitemp,2,25,80);


%out=VerifyHot(rsi_series,condtype,hp,oldd,newd,rcondtype,rp)

%hot long
hlong=VerifyHot(rsitemp,4,75,80,5,2,25);

%hot short
hshort=VerifyHot(rsitemp,2,25,80,5,4,75);