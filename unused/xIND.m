%% timer:   startat(timer('TimerFcn','xlazy2021'),'17:06:00');

addpath('C:\101510\functions') 
cd('C:\101510\database\lists')
ma_p = 31;         % MA period
ma_consecutive = 52; % Stock must be above MA for >52 days (i.e., at least 53 days)
gap_pct = 0.20;    % 20% gap up
gap_lookback = 45; % Lookback for gap in the last 45 trading days
db_path = 'C:\101510\database\'; % Path to your data files
f1  = '-START';
f2  = '-END';
sold='01-Jan-2024';
eold='16-May-2025';%<<---
snew='01-Jan-2024';%<<---
enew='16-May-2025';%<<---

%% LEADERS
update=0; %get bloomberg data
join=0;   %complete database. 
indicators=1;%run complete set of reports

%%
cd('C:\101510\')
ipath='database/';sectype='LEADERS';listname='dListLEADERS20250516'; 

%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

%%
out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
    ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);

clear type fdel ipath join listname out indicators sectype  update updq 
clc

%% MACRO
update=0; %get bloomberg data
join=0;   %complete database. 
indicators=1;%run complete set of reports

%%
cd('C:\101510\')
ipath='database/';sectype='MACRO';listname='dListMACRO20250516'; 

%%
% sold='01-Jan-2024';
% eold='16-May-2025';%<<---
% snew='01-Jan-2024';%<<---
% enew='16-May-2025';%<<---

%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

%%
out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
    ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);

clear type  fdel ipath join listname out indicators sectype update updq 
clc

%% SMART
update=0; %get bloomberg data
join=0;   %complete database. 
indicators=1;%run complete set of reports

%%
cd('C:\101510\')
ipath='database/';sectype='SMART';listname='dListSMART20250516'; 

% %%
% sold='01-Jan-2024';
% eold='16-May-2025';%<<---
% snew='01-Jan-2024';%<<---
% enew='16-May-2025';%<<---

%%
updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

%%
out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
    ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);

clear type fdel ipath join listname out indicators sectype update updq 
clc

exit

