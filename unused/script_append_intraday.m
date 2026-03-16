ss=Sdate;
ss=regexprep(ss,'/201','/1');
ss=regexprep(ss,'/','');

ee=Edate;
ee=regexprep(ee,'(\w*):(\w*)','');
ee=regexprep(ee,' ','');
ee=regexprep(ee,'/201','/1');
ee=regexprep(ee,'/','');

sstring=strcat('G:\101510\database\RSI',ss,'.mat');
estring=strcat('G:\101510\database\RSI',ee,'.mat');


load(sstring)
load('G:\101510\database\LastIntraday1K.mat')

for i=1:size(BDI,2)
    temp{1,i}=[BDI{1,i};BDIi{1,i}];
end
clear i BDI BDIi
BDI=temp;
clear temp

for i=1:size(DAILY,2)
    temp=DAILY{1,i};
    if size(temp,1)<7,temp=DAILY{1,1000};end
    D{1,i}=temp;
    clear temp
end
clear DAILY i

addpath('G:\101510\functions')
[STScore, M3Score, ST_STPD, M3_STPD, HIST_CONS, HIST_STPD, STAT]=ShortTermReport(BDI,D);

ST_STPD=[M3Score ST_STPD];

clear D 


save(estring, 'BDI', 'StockNames');


open M3_STPD
open ST_STPD
disp('Saving files')
xlswrite('G:\101510\STReportStocks.xlsx', M3_STPD, 'Stocks - Model 3', 'K2:T1501')
xlswrite('G:\101510\STReportStocks.xlsx',today-693960, 'Stocks - Model 3', 'V1:V1')
xlswrite('G:\101510\STReportStocks.xlsx', ST_STPD, 'Stocks - ST Model', 'G2:V1501')
xlswrite('G:\101510\STReportStocks.xlsx',today-693960, 'Stocks - ST Model', 'X1:X1')