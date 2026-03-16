function out=VerifyRSICondition(rsi_series,condtype,p,ndays)
% out=VerifyRSICondition(rsi_series,p)
% Verifies is rsi_series attains (given condtype) a certain parameter (p) in a time window (ndays)
%condtype =1 for "equal to"
%         =2 for "less than or equal to"
%         =3 for "less than"
%         =4 for "greater than or equal to"
%         =5 for "greater than"
%         =6 for "not equal to"


%cut the series
ls=length(rsi_series);

if ls<=ndays
    rs=rsi_series;
else
    rs=rsi_series(end-ndays+1:end,1);
end

if condtype==1
    out=double(rs==p);
elseif condtype==2
    out=double(rs<=p);
elseif condtype==3
    out=double(rs<p);
elseif condtype==4
    out=double(rs>=p);
elseif condtype==5
    out=double(rs>p);
elseif condtype==6
    out=double(rs~=p);
else out=0;
end

out=max(out);

