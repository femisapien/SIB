%RUN INTRADAY REPORTS

% Sdate='02/16/2012';
% Edate='02/17/2012 19:15';
% 
% run script_intraday_download_history
run script_append_intraday
clear, clc
disp('Finished Stocks Report')

Sdate='11/01/2011';
Edate='02/17/2012 19:15';

run script_intraday_download_history_AC
disp('Finished AC Report')

exit