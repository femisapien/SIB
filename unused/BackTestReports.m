function [BS,LONG,SHORT,BREAKS]=BackTestReports(BBGDATA,upto)

%function [BS,LONG,SHORT,BREAKS]=BackTestReports(ifile,upto)
%ifile=strcat(ifile,upto);
%ifile=strcat(ifile,'.mat');
%load(ifile);

[longaux, LONG, shortaux, SHORT,pLS]=RSIreport(BBGDATA);

[repauxcell, repauxmatrix, WEEKLY, signsBS]=WeeklyReport(BBGDATA);


BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80) HLReport(BBGDATA,260) HLReport(BBGDATA,80)];
BREAKS(:,[2 4 6 8])=[];

breakpoints=double(ismember(BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));

BS=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];

%savename=strcat('BT',upto);

