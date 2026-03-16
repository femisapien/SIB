% load('lists\countries2013.mat')
% countrynumber=28;
% [countries,trash,ncountries]=unique(country);% US is number 28
% clear trash
% indicator=find(ncountries==countrynumber);
% B=BBGDATA(:,indicator);
% 
% clear  BBGDATA countrynumber
% BBGDATA=B;
% clear B 

p=250;
q=13;
ycut=0;

% if ycut~=0
%      for i=1:size(BBGDATA,2)
%           temp=BBGDATA{1,i};
%           temp(temp(:,1)<=ycut,:)=[];
%           B2{1,i}=temp;
%           clear temp
%      end
%      clear i
%      clear BBGDATA
%      BBGDATA=B2;
%      clear B2 
% end

%first step is to create a vector with all possible dates   
temp=BBGDATA{1,1};%do the first out of loop to facilitate accumulation
temp=temp(:,1);
t=unique(temp);
clear temp

%then do the others in loop
disp('getting unique dates')
for i=2:size(BBGDATA,2),
    temp=BBGDATA{1,i};
    temp=temp(:,1);
    tt=unique(temp);
    t=[t;tt];
    t=unique(t);
    clear temp tt;
    disp(i)
end
clear i
D=t;% D is the final vector with dates
clear t


disp('calculating HL')
HHLL=HighLowGBD(BBGDATA,p);%new function (june-2013) to calculate total new low and new highs per period
Hit=HHLL(:,1);
Lot=HHLL(:,2);


disp('matching dates')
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
    disp(i)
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
    disp(i)
end
clear i

%traditional loop to calculate everything for all stocks (except highs and
%lows)
disp('calculating remaining stocks')
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,2)),:)=[];
    temp(isnan(temp(:,4)),:)=[];%take all nans for hugh and low prices to assure uniformity
    temp(isnan(temp(:,5)),:)=[];
    if size(temp,1)<=p%trick to prevent errors due to small series
        temp=zeros(p+10,size(temp,2));
    end
    
    
    sc=[temp(:,1) temp(:,2)];%closing prices
       rt=[sc(:,1) Returns(sc(:,2),1,1)];
       m50p=[sc(:,1) MAC(sc(:,2),p,0,1)];
       m50m=[sc(:,1) MAC(sc(:,2),q,0,-1)];
    
    [trash,LOC] = ismember(D,sc(:,1));%find series dates in unique dates. doesn't matter if uses high or low since both were cleared in the same way
    clear trash
    for j=1:size(LOC,1),%loop to fill existing dates with calculated values and non-existing with nan's
        if LOC(j)~=0,
           R(j,i)=rt(LOC(j),2);
            MP50(j,i)=m50p(LOC(j),2);
            MM50(j,i)=m50m(LOC(j),2);
         else
           R(j,i)=NaN;
           MP50(j,i)=NaN;
           MM50(j,i)=NaN;
        end;
    end;
    clear j
    clear LOC sl sh sc temp rt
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
R(tt,:)=[];
MP50(tt,:)=[];
MM50(tt,:)=[];
clear tt

%count for all
Hss=H;
Lss=L;
MP50ss=MP50;
MM50ss=MM50;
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
adss=nansum(RPss,2)-nansum(RMss,2);ADSall=adss;
adcss=cumsum(adss);ADCall=adcss;

HPall=100*hss./Tss;
LPall=100*lss./Tss;


clear lss hss Tss Hss Lss *50ss *200ss ad* Rss RPss RMss
M=[D-693960 ADSall ADCall HPall LPall];



