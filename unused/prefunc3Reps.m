function MakeReports(type)
%Run reports for equities and other sec
%only one input, type
%type='s'
%or
%type='o'
%load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,datestr(today)))
tic
if type=='s'
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Stocks-START01-Jan-1996-END%s.mat',datestr(today))) 
disp('Stocks Data Loaded')
elseif  type=='o'
     load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/OtherSecs-START01-Jan-1994-END%s.mat',datestr(today))) 
disp('Currencies/Commodities/Futures/Indexes Data Loaded')
else
     error('unrecognized data type')
end


[longaux, D_LONG, shortaux, E_SHORT,pLS]=RSIreport(BBGDATA);
toc
[repauxcell, repauxmatrix, B_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
toc
C_RANGE=RangeReport(BBGDATA);
A_BS=[signsBS(:,1)+pLS(:,1) signsBS(:,2)+pLS(:,2)];

% BUY=signsBS(:,1)+pLS(:,1);
% SELL=signsBS(:,2)+pLS(:,2);

clear BBGDATA
run NameImport

%write weekly names
%write weekly data

%same for others

%name excel file with date

%send email

save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-Reports-for-%s.mat',sectype,datestr(today)))
toc
disp('Done!')