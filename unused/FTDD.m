function [d_o,d_h,fthw,ftow,fth,fto]=FTDD(date,low,last,volume,adv,mavp,thp,malp,advp,dayslb,md,bp,r1,r2,r3)
%follow through days
%date: series with dates
%low: series with low prices
%high: series with high prices
%last: series with closing prices
%volume: series with traded volumes
%adv: series with advancing issues (FOR STOCKS USE SERIES OF ONES AND PARAMETER =1, IT WILL ALWAYS PASS)
%mavp: parameter for volume moving average
%thp: parameter for return threshold
%malp: parameter for closing price moving average
%advp: parameter for minimum percentual advances
%dayslb: days to look back, when analizing the low price to hold
%md: parameter for minimum distance between "first rally attempt" and follow through
%bp: minimum amount of days required to break a follow thru. The minimum count of dd's is generally used
%r1, r2, r3: used to relax conditons
%r1 removes condition D)
%r2 removes condition E)
%r3 removes condition F)

%nan's should be eliminated before using this function

rprice=Returns(last,1,2);
% A)
acond=double(rprice>=thp);


rvol=Returns(volume,1,2);
% B)
bcond=double(rvol>0);

mav=ma(volume,mavp);
% C)
ccond=double(volume>mav);

map=ma(last,malp);
maplag=[0;map(1:end-1,1)];

% D)
if r1==1
      dcond=ones(size(last));
else  dcond=double(last>map);
end

% E)
if r2==1
      econd=ones(size(last)); 
else  econd=double(map>maplag);
end

% F)
if r3==1
      fcond=ones(size(last));
else
     fcond=double(adv>=advp);
end

fthw=acond.*bcond.*ccond.*dcond.*econd.*fcond;
ftow=acond.*bcond;

crazy=mmin(low,dayslb);
crazy_o=crazy.*ftow;
for i=1:size(crazy_o,1)
    if crazy_o(i,1)==0
    crazy_od(i,1)=0;
    else
    crazy_od(i,1)=date(max(find(low==crazy_o(i,1))),1);
    end
end
clear i
        
crazy_h=crazy.*fthw;
for i=1:size(crazy_h,1)
    if crazy_h(i,1)==0
    crazy_hd(i,1)=0;
    else
    crazy_hd(i,1)=date(max(find(low==crazy_h(i,1))),1);
    end
end
clear i

o_date=ftow.*date;
h_date=fthw.*date;


d_o=o_date-crazy_od;
d_h=h_date-crazy_hd;

fth=fthw.*double(d_h>=md);
fto=ftow.*double(d_o>=md);

for i=bp+1:size(fto,1),if max(fto(i-bp:i-1,1)==1),fto(i,1)=0;end;end;clear i
for i=bp+1:size(fth,1),if max(fth(i-bp:i-1,1)==1),fth(i,1)=0;end;end;clear i

%disp('FTD: Done!')
