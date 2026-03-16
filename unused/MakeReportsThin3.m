function bs_block =MakeReportsThin3(upto)
ipath='C:/Users/Lorenzo/Documents/MATLAB/database/RStocks2-START01-Jan-2005-END';
ipath2=sprintf('%s%s.mat',ipath,upto);
load(ipath2)
disp('Data Loaded')
[longaux, B_LONG, shortaux, C_SHORT,pLS]=RSIreport(BBGDATA);

disp('RSI Report: Done!')

disp('Model 2 calculations running')

[m2i, m2l, rsi_wm]=M2Report(BBGDATA);


[repauxcell, repauxmatrix, A_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
disp('Weekly Report: Done!')
A_WEEKLY=A_WEEKLY(:,[7 11]);A_WEEKLY=cell2mat(A_WEEKLY);

D_BREAKS=[BreaksReport2(BBGDATA,260)];


D_BREAKS(:,[2 4])=[];
breakpoints=double(ismember(D_BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));

a_bs=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];

bs_block=[a_bs m2i m2l];


clear BBGDATA

disp('Done!')