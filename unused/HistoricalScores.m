tic
load('G:\101510\database\ROtherSecs-START01-Jan-1993-END31-Jan-2012');
dates=BBGDATA{1,1}(:,1);
dates(find(dates(:,1)<=datenum('01-Jan-1994')),:)=[];

clear BBGDATA

cd('G:\101510\')
for j=1:1%length(dates)

update=0; %get bloomberg data
join=0;   %complete database. Still can be killed below with updq
reports=1;%run complete set of reports
load('G:\101510\database\ROtherSecs-START01-Jan-1993-END31-Jan-2012');
ipath='database\';sectype='ROtherSecs';
listadd='AC032311.mat';%<<---

sold='01-Jan-1993';
eold='01-Jan-1993';%<<---
snew='01-Jan-1993';%<<---
enew=datestr(dates(j,1));%<<---
disp(enew)
updq=1;%to create a new DB from the beginning use only snew and enew
dtype=0;%historical

A_WEEKLY=MRCH(update,join,reports,ipath,sectype,sold,eold,snew,enew,listadd,updq,dtype,0);

clear   datatype e emailys s savepath seclistpath seclistvarname updq update sold sectype ...
reports listadd join ipath eold snew dtype eold snew

v=[(datenum(enew)-693960) A_WEEKLY(1,1:8)];
for i=2:length(A_WEEKLY)
    temp=[(datenum(enew)-693960) A_WEEKLY(i,1:8)];
   v=[v temp];
    clear temp 
end
%HISTORY=zeros(1158,1645);
HISTORY(j,1:2250)=v;
save('T250results.mat','HISTORY');
clear v A_WEEKLY
disp(j)
end
clear i j enew
toc    