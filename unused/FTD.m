function [dist_o,dist_h,ftheavywannabe,ftoriginalwannabe,ftheavy,ftoriginal]=FTD(date,low,high,last,volume,adv,mavp,thp,malp,advp,dayslb,mindist,breakp)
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
%mindist: parameter for minimum distance between "first rally attempt" and follow through
%breakp: minimum amount of days required to break a follow thru. The
%minimum count of dd's is generally used

%nan's should be eliminated before using this function

rprice=Returns(last,1,2);
acond=double(rprice>=thp);

rvol=Returns(volume,1,2);
bcond=double(rvol>0);

mav=ma(volume,mavp);
ccond=double(volume>mav);

map=ma(last,malp);
maplag=[0;map(1:end-1,1)];
dcond=double(last>map);

econd=double(map>maplag);

fcond=double(adv>=advp);

ftheavywannabe=acond.*bcond.*ccond.*dcond.*econd.*fcond;
ftoriginalwannabe=acond.*bcond;

crazy=mmin(low,dayslb);
crazy_o=crazy.*ftoriginalwannabe;
for i=1:size(crazy_o,1)
    if crazy_o(i,1)==0
    crazy_od(i,1)=0;
    else
    crazy_od(i,1)=date(max(find(low==crazy_o(i,1))),1);
    end
end
clear i
        
crazy_h=crazy.*ftheavywannabe;
for i=1:size(crazy_h,1)
    if crazy_h(i,1)==0
    crazy_hd(i,1)=0;
    else
    crazy_hd(i,1)=date(max(find(low==crazy_h(i,1))),1);
    end
end
clear i

o_date=ftoriginalwannabe.*date;
h_date=ftheavywannabe.*date;


dist_o=o_date-crazy_od;
dist_h=h_date-crazy_hd;

ftheavy=ftheavywannabe.*double(dist_h>=mindist);
ftoriginal=ftoriginalwannabe.*double(dist_o>=mindist);

for i=breakp:size(ftheavy,1),if max(ftheavy(i-breakp+1:i,1)>1),ftheavy(i-beakp+1,1)=0;end;end;clear i
for i=breakp:size(ftoriginal,1),if max(ftoriginal(i-breakp+1:i,1)>1),ftoriginal(i-beakp+1,1)=0;end;end;clear i


