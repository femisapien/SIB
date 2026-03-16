function out=GBD2(sectype,secpath,from,upto,gtype,cutoff)

%gentype=0 for all base or gentype=1 for incremental
%gtype=0;
fname=sprintf('%s-START%s-END%s.mat',sectype,from,upto);
ipath='database/';
ipath2=sprintf('%s%s',ipath,fname);
secpath2=sprintf('%s%s.mat',ipath,secpath);
load(secpath2);
load(ipath2);
clear datatype s e emailys fix hfix savepath seclist* 
p=52;%parameter for His and Lows %%% was 65
q=13; %parameter for ma comparison 1 %%% was 50
x=30;%parameter for ma comparison 2 %%% was 200
ycut=cutoff;%days to cut. currently starts at 01-jul-2009



if ycut~=0
     for i=1:size(BBGDATA,2)
          temp=BBGDATA{1,i};
          temp(temp(:,1)<=ycut,:)=[];
          B2{1,i}=temp;
          clear temp
     end
     clear i
     clear BBGDATA
     BBGDATA=B2;
     clear B2 
end



for i=1:size(BBGDATA,2)
temp=BBGDATA{1,i};
temp(isnan(temp(:,2)),:)=[];%last
temp(isnan(temp(:,4)),:)=[];%highs
temp(isnan(temp(:,5)),:)=[];%lows
temp=[temp(:,1) temp(:,2) temp(:,4) temp(:,5)];
tw=weeknum(temp(:,1));
ty=year(temp(:,1));
td=datestr(temp(:,1));

NumObs = size(temp,1);
for k=1:NumObs,n(k,1)=strcat({'o'},num2str(k));end
index=strcat(num2str(ty),'-',num2str(tw));
NameObs=n;
clear n td ty tw k
group = nominal(index);
tempDataSet = dataset({group,'index'},{temp,'D','C','H','L'},'ObsNames',NameObs);
stats = grpstats(tempDataSet ,'index',{@mean,@max,@min});
a=size(stats.max_C,1);
temp2=[stats.max_D stats.max_C zeros(a,1) stats.max_H stats.min_L zeros(a,1)];
B{1,i}=temp2;
clear temp* NameObs NumObs group index stats a
disp(i)
end
clear i


clear BBGDATA
BBGDATA=B;
clear B



%first step is to create a vector with all possible dates
temp=BBGDATA{1,1};%do the first out of loop to facilitate accumulation
temp=temp(:,1);
t=unique(temp);
clear temp

%then do the others in loop
for i=2:size(BBGDATA,2),
    temp=BBGDATA{1,i};
    temp=temp(:,1);
    tt=unique(temp);
    t=[t;tt];
    t=unique(t);
    clear temp tt;
end
clear i
D=t;% D is the final vector with dates
clear t

HHLL=HighLowGBD(BBGDATA,p);%new function (june-2013) to calculate total new low and new highs per period
Hit=HHLL(:,1);
Lot=HHLL(:,2);

for i=1:size(HHLL,1)
    tempH=cell2mat(Hit(i,:));
    [trash,LOC] = ismember(D,tempH(:,1));
    clear trash
    for j=1:size(LOC,1)
        if LOC(j)~=0,
            H(j,i)=tempH(LOC(j),2);
        else
            H(j,i)=NaN;
        end
    end
        clear j
    clear LOC tempH
    %disp(i)
end
clear i

for i=1:size(HHLL,1)
    tempL=cell2mat(Lot(i,:));
    [trash,LOC] = ismember(D,tempL(:,1));
    clear trash
    for j=1:size(LOC,1)
        if LOC(j)~=0,
            L(j,i)=tempL(LOC(j),2);
        else
            L(j,i)=NaN;
        end
    end
        clear j
    clear LOC tempL
    %disp(i)
end
clear i

%traditional loop to calculate everything for all stocks (except highs and
%lows)
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,2)),:)=[];
    temp(isnan(temp(:,4)),:)=[];%take all nans for hugh and low prices to assure uniformity
    temp(isnan(temp(:,5)),:)=[];
    if size(temp,1)<=p%trick to prevent errors due to small series
        temp=zeros(p+10,size(temp,2));
    end
    
    
    sc=[temp(:,1) temp(:,2)];%closing prices
    m50p=[sc(:,1) MAC(sc(:,2),q,0,1)];
    m50m=[sc(:,1) MAC(sc(:,2),q,0,-1)];
    m200p=[sc(:,1) MAC(sc(:,2),x,0,1)];
    m200m=[sc(:,1) MAC(sc(:,2),x,0,-1)];
    rt=[sc(:,1) Returns(sc(:,2),1,1)];
    
    [trash,LOC] = ismember(D,sc(:,1));%find series dates in unique dates. doesn't matter if uses high or low since both were cleared in the same way
    clear trash
    for j=1:size(LOC,1),%loop to fill existing dates with calculated values and non-existing with nan's
        if LOC(j)~=0,
            
            MP50(j,i)=m50p(LOC(j),2);
            MM50(j,i)=m50m(LOC(j),2);
            MP200(j,i)=m200p(LOC(j),2);
            MM200(j,i)=m200m(LOC(j),2);
            R(j,i)=rt(LOC(j),2);
            
        else
            
            MP50(j,i)=NaN;
            MM50(j,i)=NaN;
            MP200(j,i)=NaN;
            MM200(j,i)=NaN;
            R(j,i)=NaN;
        end;
    end;
    clear j
    clear LOC m50* m200* sl sh sc temp rt
    disp(i)
end
clear i

%get rid of days with less than 20% companies n the market
for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};
     temp=temp(:,1);
     tt{i,1}=temp;
     clear temp
end
clear i
tt=cell2mat(tt);
tt=tabulate(tt);
tt=tt(:,1:2);
tt(tt(:,2)==0,:)=[];
tt=find(tt(:,2)<=0.2*size(BBGDATA,2));

%clean
D(tt,:)=[];
H(tt,:)=[];
L(tt,:)=[];
MP50(tt,:)=[];
MM50(tt,:)=[];
MP200(tt,:)=[];
MM200(tt,:)=[];
R(tt,:)=[];
clear tt


%calculations for mid
%load('C:\Users\Lorenzo\Documents\MATLAB\database\midsjul0808.mat');
[mid,trash,upsmid]=unique(midsector);%midsector is the classification with 39 sectors
clear trash

for i=1:length(mid)
    Hss=H(:,upsmid(:,1)==i);
    Lss=L(:,upsmid(:,1)==i);
    %MP50 stands for "MOVING AVERAGE 50 DAYS PLUS
    %MM50 stands for "MOVING AVERAGE 50 DAYS MINUS
    MP50ss=MP50(:,upsmid(:,1)==i);
    MM50ss=MM50(:,upsmid(:,1)==i);
    MP200ss=MP200(:,upsmid(:,1)==i);
    MM200ss=MM200(:,upsmid(:,1)==i);
    Rss=R(:,upsmid(:,1)==i);
    RPss=double(Rss>0);
    RMss=double(Rss<0);
    
for j=1:size(MP50ss,1)%counts NaN's for His and Lows
    temp=MP50ss(j,:);
    nh=double(isnan(temp));
    nn(j,1)=sum(nh);
end
clear j temp nh

Tss=size(MP50ss,2)-nn;%gets total valid for His and Lows
clear nn

% Smid STANDS FOR SECTOR MID
hss=nansum(Hss,2);
HSmid(:,i)=hss;
lss=nansum(Lss,2);
LSmid(:,i)=lss;
mp50ss=nansum(MP50ss,2);
MP50Smid(:,i)=mp50ss;
mm50ss=nansum(MM50ss,2);
MM50Smid(:,i)=mm50ss;
mp200ss=nansum(MP200ss,2);
MP200Smid(:,i)=mp200ss;
mm200ss=nansum(MM200ss,2);
MM200Smid(:,i)=mm200ss;
%a/d
adss=nansum(RPss,2)-nansum(RMss,2);
ADSmid(:,i)=adss;
adcss=cumsum(adss);
ADCmid(:,i)=adcss;


% Pmid STANDS FOR PERCENTUAL MID
HPmid(:,i)=100*hss./Tss;
LPmid(:,i)=100*lss./Tss;
MP50Pmid(:,i)=100*mp50ss./Tss;
MM50Pmid(:,i)=100*mm50ss./Tss;
MP200Pmid(:,i)=100*mp200ss./Tss;
MM200Pmid(:,i)=100*mm200ss./Tss;
%A/D net percentual doesn't make sense 

clear lss hss Tss Hss Lss *50ss *200ss ad* Rss RPss RMss
disp(i)
end
clear i,clc



%count for all
Hss=H;
Lss=L;
MP50ss=MP50;
MM50ss=MM50;
MP200ss=MP200;
MM200ss=MM200;
Rss=R;
RPss=double(Rss>0);
RMss=double(Rss<0);
    
for j=1:size(MP50ss,1)
    temp=MP50ss(j,:);
    nh=double(isnan(temp));
    nn(j,1)=sum(nh);
end
clear j temp nh

Tss=size(MP50ss,2)-nn;clear nn

hss=nansum(Hss,2);HSall=hss;
lss=nansum(Lss,2);LSall=lss;
mp50ss=nansum(MP50ss,2);MP50Sall=mp50ss;
mm50ss=nansum(MM50ss,2);MM50Sall=mm50ss;
mp200ss=nansum(MP200ss,2);MP200Sall=mp200ss;
mm200ss=nansum(MM200ss,2);MM200Sall=mm200ss;
adss=nansum(RPss,2)-nansum(RMss,2);ADSall=adss;
adcss=cumsum(adss);ADCall=adcss;

HPall=100*hss./Tss;
LPall=100*lss./Tss;
MP50Pall=100*mp50ss./Tss;
MM50Pall=100*mm50ss./Tss;
MP200Pall=100*mp200ss./Tss;
MM200Pall=100*mm200ss./Tss;

clear lss hss Tss Hss Lss *50ss *200ss ad* Rss RPss RMss


% %count for all US (NEW sep-24th)
% 
% %first get list of countries
% load('C:\Users\Lorenzo\Documents\MATLAB\database\lists\countries110308.mat');
% %then get country assignments via unique function
% [countries,trash,ncountries]=unique(country);% US is number 65
% clear trash
% 
% 
% %create temp variables with data from original matrix selecting country
% 
% USN=65;
% Hss=H(:,ncountries(:,1)==USN);
% Lss=L(:,ncountries(:,1)==USN);
% MP50ss=MP50(:,ncountries(:,1)==USN);
% MM50ss=MM50(:,ncountries(:,1)==USN);
% MP200ss=MP200(:,ncountries(:,1)==USN);
% MM200ss=MM200(:,ncountries(:,1)==USN);
% Rss=R(:,ncountries(:,1)==USN);
% RPss=double(Rss>0);
% RMss=double(Rss<0);
%     
% for j=1:size(Hss,1)
%     temp=Hss(j,:);
%     nh=double(isnan(temp));
%     nn(j,1)=sum(nh);
% end
% clear j temp nh
% 
% Tss=size(Hss,2)-nn;clear nn
% 
% hss=nansum(Hss,2);HSall=hss;
% lss=nansum(Lss,2);LSall=lss;
% mp50ss=nansum(MP50ss,2);MP50Sall=mp50ss;
% mm50ss=nansum(MM50ss,2);MM50Sall=mm50ss;
% mp200ss=nansum(MP200ss,2);MP200Sall=mp200ss;
% mm200ss=nansum(MM200ss,2);MM200Sall=mm200ss;
% adss=nansum(RPss,2)-nansum(RMss,2);ADSUS=adss;
% adcss=cumsum(adss);ADCUS=adcss;
% 
% %totals named for US
% HPUS=100*hss./Tss;
% LPUS=100*lss./Tss;
% MP50PUS=100*mp50ss./Tss;
% MM50PUS=100*mm50ss./Tss;
% MP200PUS=100*mp200ss./Tss;
% MM200PUS=100*mm200ss./Tss;
% 
% clear lss hss Tss Hss Lss *50ss *200ss ad* Rss RPss RMss


% %join mid and all
% mid2=[mid;{'All Stocks';'All US Stocks (3136)'}];
% HPmid=[HPmid HPall HPUS];
% LPmid=[LPmid LPall LPUS];
% MP50Pmid=[MP50Pmid MP50Pall MP50PUS];
% MM50Pmid=[MM50Pmid MM50Pall MM50PUS];
% MP200Pmid=[MP200Pmid MP200Pall MP200PUS];
% MM200Pmid=[MM200Pmid MM200Pall MM200PUS];
% ADSmid=[ADSmid ADSall ADSUS];
% ADCmid=[ADCmid ADCall ADCUS];


%join mid and all
mid2=[mid;{'All Stocks'}];
HPmid=[HPmid HPall];
LPmid=[LPmid LPall];
MP50Pmid=[MP50Pmid MP50Pall];
MM50Pmid=[MM50Pmid MM50Pall];
MP200Pmid=[MP200Pmid MP200Pall];
MM200Pmid=[MM200Pmid MM200Pall];
ADSmid=[ADSmid ADSall];
ADCmid=[ADCmid ADCall];
cd('database/sector_pdf')
save(sprintf('%s_breadth_%s_2.mat',sectype,datestr(upto,'dd-mmm-yyyy')));

out='Done!';
%run('C:\Users\Lorenzo\Documents\MATLAB\database\sector_pdf\hislows_plots')





% [sub,trash,upssub]=unique(subsector);%subsector is the detailed classification, 104 sectors
% clear trash
% 
% for i=1:length(sub)
%     Hss=H(:,upssub(:,1)==i);
%     Lss=L(:,upssub(:,1)==i);
%     
% for j=1:size(Hss,1)
%     temp=Hss(j,:);
%     nh=double(isnan(temp));
%     nn(j,1)=sum(nh);
% end
% clear j temp nh
% 
% Tss=size(Hss,2)-nn;
% clear nn
% 
% hss=nansum(Hss,2);
% HSsub(:,i)=hss;
% lss=nansum(Lss,2);
% LSsub(:,i)=lss;
% 
% 
% HPsub(:,i)=100*hss./Tss;
% LPsub(:,i)=100*lss./Tss;
% 
% clear lss hss Tss Hss Lss
% disp(i)
% end
% clear i


% [big,trash,upsbig]=unique(bigsector);%bigsector is the classification with 11 sectors
% clear trash
% 
% for i=1:length(big)
%     Hss=H(:,upsbig(:,1)==i);
%     Lss=L(:,upsbig(:,1)==i);
%     
% for j=1:size(Hss,1)
%     temp=Hss(j,:);
%     nh=double(isnan(temp));
%     nn(j,1)=sum(nh);
% end
% clear j temp nh
% 
% Tss=size(Hss,2)-nn;
% clear nn
% 
% hss=nansum(Hss,2);
% HSbig(:,i)=hss;
% lss=nansum(Lss,2);
% LSbig(:,i)=lss;
% 
% 
% HPbig(:,i)=100*hss./Tss;
% LPbig(:,i)=100*lss./Tss;
% 
% clear lss hss Tss Hss Lss
% disp(i)
% end
% clear i



