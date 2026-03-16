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