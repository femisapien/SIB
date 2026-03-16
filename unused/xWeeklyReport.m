%% timer startat(timer('TimerFcn','xWeeklyReport'),'19:15:00');

% function out=xWeeklyReport(date_string,cutoff,xstep)
%% xWeeklyReport
warning off
addpath('C:\101510\functions')
cd('C:\101510\database')
load('RStocks2-START01-Jan-2012-END17-Nov-2023.mat')
cd('C:\101510\plots')
date_string='20231117';
cutoff=737791;%01-jan-2020
xstep=150;
slices=sub; 

%% CLACULATE H/L DAILY
% % out=xMaxMin(BBGDATA,w1,xtype,dd,previous_data)
xDHL1=xMaxMin(BBGDATA,65,0,0,0);

xDHL2=xMaxMin(BBGDATA,260,0,0,0);


%% CALCULATE H/L WEEKLY 
%  out=xWA(BBGDATA,method);
xWHL2n=xWA(xDHL2,1);
xWHL2s=xWA(xDHL2,2);


%% CALCULATE DAILY AND WEEKLY MA
% [DMA1, DMA2, WMA1, WMA2]=xMAfun(BBGDATA,d1,d2,w1,w2);
[xDMA1, xDMA2, xWMA1, xWMA2]=xMAfun(BBGDATA,50,200,13,30);

 
%% CHECK MA's
% % [xMAa, xMAb]=xMaCheck(DMA1t)
[xDMA1a, xDMA1b]=xMaCheck(xDMA1);
[xDMA2a, xDMA2b]=xMaCheck(xDMA2);

[xWMA1a, xWMA1b]=xMaCheck(xWMA1);
[xWMA2a, xWMA2b]=xMaCheck(xWMA2);

clear xDMA1 xDMA2 xWMA1 xWMA2


%% CREATE VECTOR INDEXED BY S&P DATES
% % out=xCreateVector(BDATA,column1,column2)
vDH1=xCreateVector(xDHL1,1,2);
vDL1=xCreateVector(xDHL1,1,3);

vDH2=xCreateVector(xDHL2,1,2);
vDL2=xCreateVector(xDHL2,1,3);

vWH2n=xCreateVector(xWHL2n,1,2);
vWL2n=xCreateVector(xWHL2n,1,3);

vWH2s=xCreateVector(xWHL2s,1,2);
vWL2s=xCreateVector(xWHL2s,1,3);

vDMA1a=xCreateVector(xDMA1a,1,4);
vDMA1b=xCreateVector(xDMA1b,1,4);

vDMA2a=xCreateVector(xDMA2a,1,4);
vDMA2b=xCreateVector(xDMA2b,1,4);

vWMA1a=xCreateVector(xWMA1a,1,4);
vWMA1b=xCreateVector(xWMA1b,1,4);

vWMA2a=xCreateVector(xWMA2a,1,4);
vWMA2b=xCreateVector(xWMA2b,1,4);



%% DAILY WORLD - CREATE DATA
% % [xSpiltStats, xNameLegend]=xSplitter(vH1,adr_filter, ...
% %     adr_set,country_filter,country_list,country_set,name_splitter)

[sDH1, sDLeg]=xSplitter(vDH1,1,main,0,0,0,slices);%names only on the first
sDL1=xSplitter(vDL1,1,main,0,0,0,slices);

sDH2=xSplitter(vDH2,1,main,0,0,0,slices);
sDL2=xSplitter(vDL2,1,main,0,0,0,slices);

sDMA1a=xSplitter(vDMA1a,1,main,0,0,0,slices);
sDMA1b=xSplitter(vDMA1b,1,main,0,0,0,slices);

sDMA2a=xSplitter(vDMA2a,1,main,0,0,0,slices);
sDMA2b=xSplitter(vDMA2b,1,main,0,0,0,slices);


%% DAILY WORLD - PLOT

period='Daily';
region='World';
out=xGenPlots(sDLeg,sDH1,sDH2,sDMA1a,sDMA2a,sDL1,sDL2,sDMA1b,sDMA2b,cutoff,xstep,date_string,period,region);
DailyWorld=struct;
DailyWorld.DLegends=sDLeg;
DailyWorld.DHL065=[sDH1 sDL1];
DailyWorld.DHL260=[sDH2 sDL2];
DailyWorld.DMA050=[sDMA1a sDMA1b];
DailyWorld.DMA200=[sDMA2a sDMA2b];
clear sDH1 sDLeg sDL1 sDH2 sDL2 sDMA1a sDMA1b sDMA2a sDMA2b out period region 

%% DAILY US (number 35) - CREATE DATA
% % [xSpiltStats, xNameLegend]=xSplitter(vH1,adr_filter, ...
% %     adr_set,country_filter,country_list,country_set,name_splitter)
us_num=35;
[sDH1, sDLeg]=xSplitter(vDH1,1,main,1,country,us_num,slices);%names only on the first

sDL1=xSplitter(vDL1,1,main,1,country,us_num,slices);

sDH2=xSplitter(vDH2,1,main,1,country,us_num,slices);
sDL2=xSplitter(vDL2,1,main,1,country,us_num,slices);

sDMA1a=xSplitter(vDMA1a,1,main,1,country,us_num,slices);
sDMA1b=xSplitter(vDMA1b,1,main,1,country,us_num,slices);

sDMA2a=xSplitter(vDMA2a,1,main,1,country,us_num,slices);
sDMA2b=xSplitter(vDMA2b,1,main,1,country,us_num,slices);


%% DAILY US - PLOT
period='Daily';
region='US';
out=xGenPlots(sDLeg,sDH1,sDH2,sDMA1a,sDMA2a,sDL1,sDL2,sDMA1b,sDMA2b,cutoff,xstep,date_string,period,region);
DailyUS=struct;
DailyUS.DLegends=sDLeg;
DailyUS.DHL065=[sDH1 sDL1];
DailyUS.DHL260=[sDH2 sDL2];
DailyUS.DMA050=[sDMA1a sDMA1b];
DailyUS.DMA200=[sDMA2a sDMA2b];
clear sDH1 sDLeg sDL1 sDH2 sDL2 sDMA1a sDMA1b sDMA2a sDMA2b out  period region 


%% WEEKLY WORLD _ GENERATE DATA
[sWH2n, sWLeg]=xSplitter(vWH2n,1,main,0,0,0,slices);
sWL2n=xSplitter(vWL2n,1,main,0,0,0,slices);

sWH2s=xSplitter(vWH2s,1,main,0,0,0,slices);
sWL2s=xSplitter(vWL2s,1,main,0,0,0,slices);

sWMA1a=xSplitter(vWMA1a,1,main,0,0,0,slices);
sWMA1b=xSplitter(vWMA1b,1,main,0,0,0,slices);

sWMA2a=xSplitter(vWMA2a,1,main,0,0,0,slices);
sWMA2b=xSplitter(vWMA2b,1,main,0,0,0,slices);

%% WEEKLY WORLD - PLOT
period='Weekly';
region='World';
out=xGenPlots2(sWLeg,sWH2n,sWL2n,sWMA1a,sWMA2a,sWMA1b,sWMA2b,cutoff,xstep,date_string,period,region);
WeeklyWorld=struct;
WeeklyWorld.WLegends=sWLeg;
WeeklyWorld.WHL052=[sWH2n sWL2n sWH2s sWL2s];
WeeklyWorld.WMA013=[sWMA1a sWMA1b];
WeeklyWorld.WMA030=[sWMA2a sWMA2b];
clear out sWLeg sWH2n sWL2n sWH2s sWL2s sWMA1a sWMA1b sWMA2a sWMA2b period region 

%% WEEKLY US - GENERATE DATA
[sWH2n, sWLeg]=xSplitter(vWH2n,1,main,1,country,us_num,slices);
sWL2n=xSplitter(vWL2n,1,main,1,country,us_num,slices);

sWH2s=xSplitter(vWH2s,1,main,1,country,us_num,slices);
sWL2s=xSplitter(vWL2s,1,main,1,country,us_num,slices);

sWMA1a=xSplitter(vWMA1a,1,main,1,country,us_num,slices);
sWMA1b=xSplitter(vWMA1b,1,main,1,country,us_num,slices);

sWMA2a=xSplitter(vWMA2a,1,main,1,country,us_num,slices);
sWMA2b=xSplitter(vWMA2b,1,main,1,country,us_num,slices);

%% WEEKLY US - PLOT
period='Weekly';
region='US';
out=xGenPlots2(sWLeg,sWH2n,sWL2n,sWMA1a,sWMA2a,sWMA1b,sWMA2b,cutoff,xstep,date_string,period,region);
WeeklyUS=struct;
WeeklyUS.WLegends=sWLeg;
WeeklyUS.WHL052=[sWH2n sWL2n sWH2s sWL2s];
WeeklyUS.WMA013=[sWMA1a sWMA1b];
WeeklyUS.WMA030=[sWMA2a sWMA2b];
clear out sWLeg sWH2n sWL2n sWH2s sWL2s sWMA1a sWMA1b sWMA2a sWMA2b  period region 

%% WEEKLY JAPAN (number 19) - GENERATE DATA
% % [xSpiltStats, xNameLegend]=xSplitter(vH1,adr_filter, ...
% %     adr_set,country_filter,country_list,country_set,name_splitter)
jp_num=18;
[sWH2n, sWLeg]=xSplitter(vWH2n,1,main,1,country,jp_num,slices);
sWL2n=xSplitter(vWL2n,1,main,1,country,jp_num,slices);

sWH2s=xSplitter(vWH2s,1,main,1,country,jp_num,slices);
sWL2s=xSplitter(vWL2s,1,main,1,country,jp_num,slices);

sWMA1a=xSplitter(vWMA1a,1,main,1,country,jp_num,slices);
sWMA1b=xSplitter(vWMA1b,1,main,1,country,jp_num,slices);

sWMA2a=xSplitter(vWMA2a,1,main,1,country,jp_num,slices);
sWMA2b=xSplitter(vWMA2b,1,main,1,country,jp_num,slices);

%% WEEKLY JAPAN - PLOT
period='Weekly';
region='JP';
out=xGenPlots2(sWLeg,sWH2n,sWL2n,sWMA1a,sWMA2a,sWMA1b,sWMA2b,cutoff,xstep,date_string,period,region);
WeeklyJP=struct;
WeeklyJP.WLegends=sWLeg;
WeeklyJP.WHL052=[sWH2n sWL2n sWH2s sWL2s];
WeeklyJP.WMA013=[sWMA1a sWMA1b];
WeeklyJP.WMA030=[sWMA2a sWMA2b];
clear sWLeg sWH2n sWL2n sWH2s sWL2s sWMA1a sWMA1b sWMA2a sWMA2b out  period region 


%% WEEKLY EUROPE ([3 8 9 10 11 12 15 17 20 22 23 25 26 27 30 31 32 34])
% % GENERATE DATA
% % [xSpiltStats, xNameLegend]=xSplitter(vH1,adr_filter, ...
% %     adr_set,country_filter,country_list,country_set,name_splitter)
cs=[3 8 9 10 11 12 15 17 20 22 23 25 26 27 30 31 32 34];
[sWH2n, sWLeg]=xSplitter(vWH2n,1,main,1,country,cs,slices);
sWL2n=xSplitter(vWL2n,1,main,1,country,cs,slices);

sWH2s=xSplitter(vWH2s,1,main,1,country,cs,slices);
sWL2s=xSplitter(vWL2s,1,main,1,country,cs,slices);

sWMA1a=xSplitter(vWMA1a,1,main,1,country,cs,slices);
sWMA1b=xSplitter(vWMA1b,1,main,1,country,cs,slices);

sWMA2a=xSplitter(vWMA2a,1,main,1,country,cs,slices);
sWMA2b=xSplitter(vWMA2b,1,main,1,country,cs,slices);
clear cs

%% WEEKLY EUROPE - PLOT
period='Weekly';
region='EU';
out=xGenPlots2(sWLeg,sWH2n,sWL2n,sWMA1a,sWMA2a,sWMA1b,sWMA2b,cutoff,xstep,date_string,period,region);
WeeklyEU=struct;
WeeklyEU.WLegends=sWLeg;
WeeklyEU.WHL052=[sWH2n sWL2n sWH2s sWL2s];
WeeklyEU.WMA013=[sWMA1a sWMA1b];
WeeklyEU.WMA030=[sWMA2a sWMA2b];
clear sWLeg sWH2n sWL2n sWH2s sWL2s sWMA1a sWMA1b sWMA2a sWMA2b out  period region 

cd('C:\101510\plots');
savepath=strcat('WRD_',date_string,'.mat');
save(savepath);
out='Plots Finished.'
exit





