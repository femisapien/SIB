function [hlc, hli, Mhighs, Mlows, Mhighsh, Mlowsl, ms]=HiLo(iname,bw,hw,tt)
%HiLo
%computes, high and low prices for the members of a stock index
%inputs
     %the stock index name: iname
     %the backwards window, used to evaluate the extreme values: bw
     %the last day (generally current day): tt
%output
%a time series with dates and a vector indicating if each day was an extreme for each stock in the index
%a matrix with dates, number of lowas and number of high, at each given day (sw) and relative to total stocks in the index
%
% ***  USES THE FUNCTION GetIndexMembers  ***     

% iname='IBOV';
% bw=252;
% tt=today;
s=tt-hw;%an approximation to ensure computation
e=tt;

clear  tt


%get names
ms=GetIndexMembers(iname);
%inform how many members
disp(sprintf('Index members loaded. %s Index has %d members.',iname,size(ms,1)))

for i=1:size(ms,1)
%open the stock i as temp line     
tempn=ms{i,1};
%get the weight of each i issue
%tempw=str2num(ms{i,2});
%then go to bloomberg to get the data
cblp=bloomberg;
%if isconnection(cblp)==1,disp('Connected');else, disp('Not Connected');end
tempd=fetch(cblp,sprintf('%s Equity',tempn),'HISTORY',{'PX_LAST';'PX_HIGH';'PX_LOW'},datestr(s),datestr(e),'dis');
close(cblp),clear cblp

dates=tempd(:,1);


%using close price
prices=tempd(:,2);
cprice=prices(end);



%calc high from last price series
phigh=mmax(prices,bw);chigh=phigh(end);
if cprice>chigh, Mhighs(i,1)=dates(end);Mhighs(i,2)=cprice; else, Mhighs(i,:)=[0 0]; end

%calc low from last price series
plow=mmin(prices,bw);clow=plow(end);
if cprice<clow, Mlows(i,1)=dates(end); Mlows(i,2)=cprice;else, Mlows(i,:)=[0 0];end

%using intraday high price
pricesh=tempd(:,3);cpriceh=pricesh(end);
phighh=mmax(pricesh,bw);chighh=phighh(end);

if cpriceh>chighh, Mhighsh(i,1)=dates(end); Mhighsh(i,2)=cprice; else , Mhighsh(i,:)=[0 0]; end

%using intraday low price
pricesl=tempd(:,4);cpricel=pricesl(end);
plowl=mmin(pricesl,bw);clowl=plowl(end);

if cpricel<clowl, Mlowsl(i,1)=dates(end); Mlowsl(i,2)=cpricel; else , Mlowsl(i,:)=[0 0]; end

clear plow* clow* phigh* chigh* temp* dates prices* low* high*

disp(i)

end
clear i
hc=Mhighs(:,2)>0; lc=Mlows(:,2)>0;
hh=Mhighsh(:,2)>0; ll=Mlowsl(:,2)>0;
hlc=[sum(hc) sum(lc)];
hli=[sum(hh) sum(ll)];

