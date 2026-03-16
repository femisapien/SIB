function [MRSI, WRSI, bsm, ssm, bsw, ssw,mah, mal,dhl]=MRReport(BBGDATA)
%calculates RSI monthly and weekly (rolling)
disp('Mean Reversion Report Running')
mec=693960;%matlab2excel constant

mp=14;%periods for rsi monthly
mlbuy=25;%limit for buy signal
mlsell=75;%limit for sell signal
mtimelimit=6;

wp=5;
wlbuy=10;
wlsell=90;
wtimelimit=16;

%calculate ma 200d and compare
for j=1:size(BBGDATA,2)
temp=BBGDATA{1,j};%extracts data
temp(isnan(temp(:,2)),:)=[];%clear eventual NaN's from last
if size(temp,1)<210
    tma=ma(temp(:,2),size(temp,1)-1);
else tma=ma(temp(:,2),200);
end
tma=tma(end,1);
if(size(BBGDATA,2))<1000 %use closing prices for asset classes
    th=temp(:,2);th(isnan(th))=[];if size(th,1)<11, th=max(th); else th=max(th(end-9:end));end;
    tl=temp(:,2);tl(isnan(tl))=[];if size(tl,1)<11, tl=min(tl); else tl=min(tl(end-9:end));end;
else
th=temp(:,4);th(isnan(th))=[];if size(th,1)<11, th=max(th); else th=max(th(end-9:end));end;
tl=temp(:,5);tl(isnan(tl))=[];if size(tl,1)<11, tl=min(tl); else tl=min(tl(end-9:end));end;
end

dh=(th-tma)/tma;
dl=(tl-tma)/tma;

if size(BBGDATA,2)<1000;%different limits for stocks and asset classes
    ph1=0.2;ph2=0.25;ph3=0.3;
    pl1=-0.2;pl2=-0.25;pl3=-0.3;
else
ph1=1;ph2=1.3;ph3=1.6;
pl1=-0.4;pl2=-0.5;pl3=-0.6;
end
w1=0.75;w2=1;w3=1.25;

if dh<ph1
    mah(j,1)=0;
elseif ph1<=dh<ph2
    mah(j,1)=w1;
elseif ph2<=dh<ph3
    mah(j,1)=w2;
else mah(j,1)=w3;
end
    
if dl>pl1
    mal(j,1)=0;
elseif pl1>=dl>pl2
    mal(j,1)=w1;
elseif pl2>=dl>pl3
    mal(j,1)=w2;
else mal(j,1)=w3;
end

    
dhl(j,:)=[dh dl];
disp(j)
clear temp tma th tl dh dl
end

    


%calculate RSI
for j=1:size(BBGDATA,2)
temp=BBGDATA{1,j};%extracts data
temp(:,3:5)=[];%eliminates unuseful columns
temp(isnan(temp(:,2)),:)=[];%clear eventual NaN's
days=day(temp(:,1));%gets dates to cut
for i=2:size(days,1),if days(i-1)>days(i),di(i-1,1)=1;else di(i-1,1)=0;end;end;%identify last day of the month
di=find(di(:,1)==1);
di=[di;size(temp,1)];%last 1 is for today
clear i 
temp=temp(di,:);
clear di days
if size(temp,1)<30
     trsi=NaN(size(temp));
else trsi=rsi(temp(:,2),mp);%calculates rsi for index
end
idate=temp(:,1)-mec;%set dates in excel format
trsi=[idate trsi];%apply above's changes
trsi(1:end-mtimelimit,:)=[];

MRSI{1,j}=trsi;

%disp(j)
clear temp trsi idate
end
clear j
%disp('Monthly RSI Calculations done')

clear mp mtimelimit


for j=1:size(BBGDATA,2)
temp=BBGDATA{1,j};%create one temp matrix for each security
temp=temp(~isnan(temp(:,2)),1:2);
temproll=temp(find(weekday(temp(:,1))==weekday(today)),:);
clear temp

if size(temproll,1)<18
     temprollrsi=NaN(size(temproll));
else
temprollrsi=rsi(temproll(:,2),wp);
end
idate=temproll(:,1)-mec;%set dates in excel format
trsi=[idate temprollrsi];%apply above's changes
trsi(1:end-wtimelimit,:)=[];
clear temproll

WRSI{1,j}=trsi;

clear idate temprollrsi 
%disp(j)
%disp('Weekly RSI Calculations done')
end
clear i wp wtimelimit mec


%counts signals for monthly RSI
for i=1:size(MRSI,2)
     temp=MRSI{1,i};
     ib=double(temp(:,2)<mlbuy);
     ib=sum(ib);
     if ib>0, bsm(i,1)=1;else bsm(i,1)=0;end
     is=double(temp(:,2)>mlsell);
     is=sum(is);
     if is>0, ssm(i,1)=1;else ssm(i,1)=0;end
     clear ib is temp
end 
clear i 

%counts signals for weekly RSI
for i=1:size(WRSI,2)
     temp=WRSI{1,i};
     ib=double(temp(:,2)<wlbuy);
     ib=sum(ib);
     if ib>0, bsw(i,1)=1;else bsw(i,1)=0;end
     is=double(temp(:,2)>wlsell);
     is=sum(is);
     if is>0, ssw(i,1)=1;else ssw(i,1)=0;end
     clear ib is temp
end 
clear i 

clear ml* wl*

disp('Mean Reversion Report Finished')

