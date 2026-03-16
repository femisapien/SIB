%% timer:   startat(timer('TimerFcn','xlazy2025'),'17:06:00');

addpath('C:\101510\functions') 
%cd('C:\101510\database\lists')

%% PARAMETERS
db_path = 'C:\101510\database\'; % Path to your data files
f1  = '-START';
f2  = '-END';
sold='01-Jan-2022';
eold='16-May-2025';%<<---
snew='01-Jan-2024';%<<---
enew='28-Oct-2025';%<<---

%% ASSET CLASSES
update=0; %get bloomberg data
join=0;   %complete database. 
reports=1;%run complete set of reports

cd('C:\101510\')
ipath='database/';sectype='ASSETS';listname='dListASSETS2025'; 

updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

out=xMRC2(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)

status = WriteOutImproved(db_path, 'ASSETS', enew, 'AC')

clear type fdel ipath join listname out indicators sectype  update updq 
clc


%% MASTER
update=0; %get bloomberg data
join=0;  %complete database. Still can be killed below with updq
reports=1;%run complete set of reports

ipath='database/';sectype='STOCKS';listname='dListMASTER2025';

sold='01-Jan-2022';
eold='16-May-2025';%<<---
snew='01-Jan-2024';%<<---

updq=1;%to create a new DB from the beginning use only sold and enew
type='S'; %stocks

out=xMRC2(update,join,reports,ipath,sectype,sold,eold,snew,enew,listname,updq,type)

status = WriteOutImproved(db_path, 'STOCKS', enew, 'SR')


clear type eold fdel ipath join listname out reports sectype snew sold update updq
clc


%%
%exit