function [A_WEEKLY,B_LONG,C_SHORT,D_BREAKS,E_GAPS,F_RSIS,G_AD]=MakeReportsThin2(ifile,sectype,upto,savequestion)
ipath='C:/Users/Lorenzo/Documents/MATLAB/database/';
ipath2=sprintf('%s%s%s.mat',ipath,ifile,upto);
load(ipath2)
disp('Data Loaded')
[longaux, B_LONG, shortaux, C_SHORT,pLS]=RSIreport(BBGDATA);

disp('RSI Report: Done!')

disp('Model 2 calculations running')
if size(BBGDATA,2)>1000
[m2i, m2l, rsi_wm]=M2Report(BBGDATA);
F_RSIS=rsi_wm;
else F_RSIS=0;
end

[repauxcell, repauxmatrix, A_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
disp('Weekly Report: Done!')
A_WEEKLY=A_WEEKLY(:,[7 11]);A_WEEKLY=cell2mat(A_WEEKLY);

[range,E_GAPS]=RangeReport(BBGDATA);
range=range(:,[3 6 9]);range=cell2mat(range);

if size(BBGDATA,2)>1000
D_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80) HLReport(BBGDATA,260) HLReport(BBGDATA,80)];
else D_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80)];
end

D_BREAKS(:,[2 4 6 8])=[];
breakpoints=double(ismember(D_BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));


disp('Accumulation/Distribution Report Running')
if size(BBGDATA,2)>1000
[ADD,MDD]=DDReport(BBGDATA);
G_AD=[ADD MDD];
else G_AD=0;
end



a_bs=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];
if size(BBGDATA,2)>1000
bs_block=[a_bs m2i m2l];
else bs_block=a_bs;
end
A_WEEKLY=[bs_block A_WEEKLY];
B_LONG=[bs_block B_LONG];
C_SHORT=[bs_block C_SHORT];
D_BREAKS=[bs_block range D_BREAKS];
if size(BBGDATA,2)>1000
G_AD=[bs_block G_AD];
else G_AD=0;
end

clear BBGDATA
if savequestion==1
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-Reports-for-%s.mat',sectype,upto));
end

disp('Done!')