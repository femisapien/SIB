function [rho,pv,rhoadj]=TSC(seclist,upto,tf,type)
%    list is a list of security tickers
%    tf is the time frame to download and calculate
%    type is zero for prices or 1 for returns
%    rhoadj is triangular (upper) and have zero for non significant correlations (p>0.15)

e=upto;
s=datestr((datenum(upto)-tf-2));
BBGDATA=EZUpdateCorr(seclist,'PX_LAST','test',s,e);

dates=BBGDATA{1,1}(:,1);
series1=BBGDATA{1,1}(:,2);

for i=2:size(BBGDATA,2)
    temp=BBGDATA{1,i}; 
    [d,o,n]=intersect(dates,temp(:,1));
    tseries(:,i-1)=temp(n,2);
    dates=d;
   
    clear d o n temp
end
clear i
 series1=[series1 tseries];
 clear tseries 
 
if type==1
     for i=1:size(series1,2)
          rs(:,i)=Returns(series1(:,i),1,2);
     end
     clear i
     series1=rs;
     clear rs
end
clear i type
[rho,pv]=corr(series1);
rhoadj=double(pv<=0.15).*triu(rho);

     