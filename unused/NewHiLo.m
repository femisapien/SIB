function [his,lows]=NewHiLo(dates,highs,lows,day,tspan)
%identifies, for a time series, whether the value at "day" is the highest or the lowest of the whole series
%also can perform the same search for past days, having "day" as reference 
%inputs are 
%dates
%highs 
%lows
%day to verify if it is a high or a low. In string format
%tspan=time span to search for highs and lows

nday=datenum(day);
cut=tspan+1;

if double(dates(end)==nday)==1%if the day is today then cut from here
dates(1:end-cut,:)=[];
highs(1:end-cut,:)=[];
lows(1:end-cut,:)=[];
else %if not cut from therre
cucut=find(dates(:,1)==nday)+1;
dates(cucut:end,:)=[];
highs(cucut:end,:)=[];
lows(cucut:end,:)=[];  
dates(1:end-cut,:)=[];
highs(1:end-cut,:)=[];
lows(1:end-cut,:)=[];
end

%high
h=nanmax(highs(:,1)); %find point(s)
hd=dates(highs(:,1)==h,1);%find date(s)
hd=hd(end);%get only newest hit
hi=double(hd==nday);%check if it's today
his=[hi h hd];%report

%low
l=nanmin(lows(:,1));
ld=dates(lows(:,1)==l,1);
ld=ld(end);
lo=double(ld==nday);
lows=[lo l ld];

