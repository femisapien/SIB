%% timer:   startat(timer('TimerFcn','xlazy2025'),'17:06:00');

addpath('C:\101510\functions') 
cd('C:\101510\database\lists')

%% PARAMETERS
ma_p = 31;         % MA period
ma_consecutive = 52; % Stock must be above MA for >52 days (i.e., at least 53 days)
gap_pct = 0.20;    % 20% gap up
gap_lookback = 45; % Lookback for gap in the last 45 trading days
db_path = 'C:\101510\database\'; % Path to your data files
f1  = '-START';
f2  = '-END';
sold='01-Jan-2022';
eold='16-May-2025';%<<---
snew='01-Jan-2024';%<<---
enew='17-Oct-2025';%<<---

% %% MACRO
% update=1; %get bloomberg data
% join=0;   %complete database. 
% indicators=1;%run complete set of reports
% 
% cd('C:\101510\')
% ipath='database/';sectype='MACRO';listname='dListMACRO2025'; 
% 
% updq=1;%to create a new DB from the beginning use only sold and enew
% type='A'; %asset classes
% 
% out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
%     ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);
% 
% clear type  fdel ipath join listname out indicators sectype update updq 
% clc
% 
% %% LEADERS
% update=1; %get bloomberg data
% join=0;   %complete database. 
% indicators=1;%run complete set of reports
% 
% %%
% cd('C:\101510\')
% ipath='database/';sectype='LEADERS';listname='dListLEADERS2025'; 
% 
% %%
% updq=1;%to create a new DB from the beginning use only sold and enew
% type='A'; %asset classes
% 
% %%
% out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
%     ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);
% 
% clear type fdel ipath join listname out indicators sectype  update updq 
% clc
% 
% %% SMART
% update=1; %get bloomberg data
% join=0;   %complete database. 
% indicators=1;%run complete set of reports
% 
% cd('C:\101510\')
% ipath='database/';sectype='SMART';listname='dListSMART2025'; 
% 
% updq=1;%to create a new DB from the beginning use only sold and enew
% type='A'; %asset classes
% 
% out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
%     ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);
% 
% 
% clear type fdel ipath join listname out indicators sectype  update updq 
% clc

% %% ASSET CLASSES
% update=1; %get bloomberg data
% join=0;   %complete database. 
% indicators=1;%run complete set of reports
% 
% cd('C:\101510\')
% ipath='database/';sectype='ASSETS';listname='dListASSETS2025'; 
% 
% updq=1;%to create a new DB from the beginning use only sold and enew
% type='A'; %asset classes
% 
% out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
%     ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);
% 
% clear type fdel ipath join listname out indicators sectype  update updq 
% clc

%% SELECTED STOCKS
update=1; %get bloomberg data
join=0;   %complete database. 
indicators=1;%run complete set of reports

cd('C:\101510\')
ipath='database/';sectype='SS';listname='dListSS2025'; 

updq=1;%to create a new DB from the beginning use only sold and enew
type='A'; %asset classes

out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
    ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);

clear type fdel ipath join listname out indicators sectype  update updq 
clc

% %% STOCKS
% update=1; %get bloomberg data
% join=0;   %complete database. 
% indicators=1;%run complete set of reports
% 
% cd('C:\101510\')
% ipath='database/';sectype='STOCKS';listname='dListSTOCKS2025'; 
% 
% updq=1;%to create a new DB from the beginning use only sold and enew
% type='A'; %asset classes
% 
% out=INDICATORS(update,join,indicators,ipath,sectype,sold,eold,snew,enew,listname,updq,type, ...
%     ma_p, ma_consecutive, gap_pct, gap_lookback, db_path, f1, f2);
% 
% clear type fdel ipath join listname out indicators sectype update updq sold eold snew ma_p ma_consecutive gap_pct gap_lookback db_path f1 f2
% clc

%%
exit