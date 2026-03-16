function [A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT,F_BREAKS,G_GAPS,H_MRS]=MakeReports(ifile,sectype,upto,savequestion)
%version 1.1, nov-20-08
% included new output, gaps, generated with RangeReport function
ipath='C:/Users/Lorenzo/Documents/MATLAB/database/';
% ifile='RStocks-START01-Jan-2005-END';
% upto='14-Jul-2008';
ipath2=sprintf('%s%s%s.mat',ipath,ifile,upto);
load(ipath2)
disp('Data Loaded')
[longaux, D_LONG, shortaux, E_SHORT,pLS,HLS2,SRSI]=RSIreport(BBGDATA);
disp('RSI Report: Done!')
[repauxcell, repauxmatrix, B_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
disp('Weekly Report: Done!')
[C_RANGE,G_GAPS]=RangeReport(BBGDATA);
disp('Range Report: Done!')

if size(BBGDATA,2)>1000
F_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80) HLReport(BBGDATA,260) HLReport(BBGDATA,80)];
else F_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80)];
end

F_BREAKS(:,[2 4 6 8])=[];
breakpoints=double(ismember(F_BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));
disp('Breaks Report: Done!')

[MRSI, WRSI, bsm, ssm,bsw,ssw]=MRReport(BBGDATA);

H_MRS=[breakpoints(:,1) breakpoints(:,2) 1.5*double(HLS2(:,1)>0) 1.5*double(HLS2(:,2)>0) bsm ssm bsw ssw ];
% [ b+ b- hl hs lm sm lw sw] to match excel spreadsheet

A_BS=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];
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