% timer: startat(timer('TimerFcn','xlazy'),'17:16:00');

addpath('C:\101510\functions') 
cd('C:\101510\database\lists')

%% SELECTED SECURITIES

%%
update=1; %get bloomberg data
join=0;   %complete database. 
reports=1;%run complete set of reports

%%
ipath='database\';sectype='ROtherSecs2';listname='dLISTSELECTED20210121'; 
%listname='dLISTSELECTED20180918'; 

%%
 sold='01-Jan-2015'; 
 eold='02-Jan-2009';%<<---
 snew='01-Jan-2011';%<<---
 enew='03-Sep-2021';%<<---
%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A2';%asset classes

%%
out=xMRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)

%%
clear type eold fdel ipath join listname out reports sectype snew sold update updq
clc

%%
d='C:\101510\database';out=WriteOut2(d,'ROtherSecs2',enew);


%% ASSET CLASSES
update=1; %get bloomberg data
join=0;   %complete database. 
reports=1;%run complete set of reports

%%
cd('C:\101510\')
ipath='database/';sectype='ROtherSecs';listname='dLISTAC20210125'; 

%%
sold='01-Jan-2015';
eold='02-Jun-2017';%<<---
snew='05-Jun-2017';%<<---
enew='03-Sep-2021';%<<---
%%

%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

%%
out=xMRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)


%%
clear type eold fdel ipath join listname out reports sectype snew sold update updq
clc
%
d='C:\101510\database';out=WriteOut(d,'ROtherSecs',enew);


%% SELECTED STOCKS
update=1; %get bloomberg data
join=0;   %complete database. 
reports=1;%run complete set of reports

%%
cd('C:\101510\')
ipath='database/';sectype='SS';listname='dListSS20210315'; 

%%
sold='01-Jan-2018';
eold='02-Feb-2021';%<<---
snew='03-Feb-2021';%<<---
enew='03-Sep-2021';%<<---
%%

%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

%%
;out=xMRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)

%%
clear type eold fdel ipath join listname out reports sectype snew sold update updq
clc
%%
d='C:\101510\database';out=WriteOut3(d,'SS',enew);

%% STOCKS
update=1; %get bloomberg data
join=1;  %complete database. Still can be killed below with updq
reports=1;%run complete set of reports

%%
ipath='database/';sectype='RStocks2';listname='dLISTSR20201103';

%%
sold='01-Jan-2012'; 
eold='21-Jan-2021';%<<---
snew='22-Jan-2021';%<<--
enew='03-Sep-2021';%<<---


%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='S'; %stocks

%%
out=xMRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)

%%
clear type eold fdel ipath join listname out reports sectype snew sold update updq
clc

%%
d='C:\101510\database';out=WriteOut(d,'RStocks2',enew);



exit

