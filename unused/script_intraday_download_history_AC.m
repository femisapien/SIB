cd('G:\101510\')
load database/lists/OSI061611
tic


c=bloomberg;
warning off
if hour(now)<16,tt=today-1;else tt=today;end
for i=1:size(StockNames,1)

BDI{1,i} = fetch(c,StockNames{i,1},'TIMESERIES',{Sdate,Edate},60);
DAILY{1,i}=fetch(c,StockNames{i,1}, 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, tt-31, tt,'dos');
disp(i)
end,clear i c
toc

for i=1:size(BDI,2)
    temp=BDI{1,i};temp(:,[6 7])=[];    B{1,i}=temp;
    clear temp
end, clear i BDI
BDI=B;clear B


save database/LastIntradayAC
addpath('G:\101510\functions')
[STScore, M3Score, ST_STPD, M3_STPD, HIST_CONS, HIST_STPD, STAT]=ShortTermReport(BDI,DAILY);
ST_STPD=[M3Score ST_STPD];


open M3_STPD
open ST_STPD

disp('Writing data')
xlswrite('G:\101510\STReportOtherAssets.xlsx', M3_STPD, 'AC - Model 3', 'K2:T51')
xlswrite('G:\101510\STReportOtherAssets.xlsx',today-693960, 'AC - Model 3', 'U1:U1')
xlswrite('G:\101510\STReportOtherAssets.xlsx', ST_STPD, 'AC - ST Model', 'G2:V51')
xlswrite('G:\101510\STReportOtherAssets.xlsx',today-693960, 'AC - ST Model', 'W1:W1')

