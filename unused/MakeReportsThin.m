function [B_WEEKLY,C_LONG,D_SHORT,E_BREAKS,F_GAPS,G_MRS,H_MRS2,I_AD]=MakeReportsThin(ifile,sectype,upto,savequestion)
%version 1.1, nov-20-08
% included new output, gaps, generated with RangeReport function
ipath='C:/Users/Lorenzo/Documents/MATLAB/database/';
% ifile='RStocks-START01-Jan-2005-END';
% upto='14-Jul-2008';
ipath2=sprintf('%s%s%s.mat',ipath,ifile,upto);
load(ipath2)
disp('Data Loaded')
[longaux, C_LONG, shortaux, D_SHORT,pLS,hls2,SRSI]=RSIreport(BBGDATA);

disp('RSI Report: Done!')
[repauxcell, repauxmatrix, B_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
disp('Weekly Report: Done!')
B_WEEKLY=B_WEEKLY(:,[7 11]);
B_WEEKLY=cell2mat(B_WEEKLY);

[range,F_GAPS]=RangeReport(BBGDATA);
range=range(:,[3 6 9]);
range=cell2mat(range);
%disp('Range Report: Done!')

if size(BBGDATA,2)>1000
E_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80) HLReport(BBGDATA,260) HLReport(BBGDATA,80)];
else E_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80)];
end

E_BREAKS(:,[2 4 6 8])=[];
breakpoints=double(ismember(E_BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));

%disp('Breaks Report: Done!')

[MRSI, WRSI, bsm, ssm, bsw, ssw,mah, mal,dhl]=MRReport(BBGDATA);
for i=1:size(MRSI,2)
    mmm(i,1)=MRSI{1,i}(end,2);
end
clear i

for i=1:size(MRSI,2)
    www(i,1)=WRSI{1,i}(end,2);
end
clear i

G_MRS=[bsm ssm bsw ssw mah mal];

H_MRS2=[www mmm];
% [ b+ b- hl hs lm sm lw sw] to match excel spreadsheet
disp('Accumulation/Distribution Report Running')
if size(BBGDATA,2)>1000
[ADD,MDD]=DDReport(BBGDATA);
I_AD=[ADD MDD];
else I_AD=0;
end


a_bs=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];
bs_block=[a_bs zeros(size(a_bs,1),2)];
B_WEEKLY=[bs_block B_WEEKLY];
C_LONG=[bs_block C_LONG];
D_SHORT=[bs_block D_SHORT];
E_BREAKS=[bs_block range E_BREAKS];
if size(BBGDATA,2)>1000
I_AD=[bs_block I_AD];
else I_AD=0;
end

disp('Calculate Scores: Done!')
% BUY=signsBS(:,1)+pLS(:,1);
% SELL=signsBS(:,2)+pLS(:,2);

clear BBGDATA
%run NameImport

%write weekly names
%write weekly data

%same for others

%name excel file with date

%send email

if savequestion==1
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-Reports-for-%s.mat',sectype,upto));
end

disp('Done!')