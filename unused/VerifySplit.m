function [splitf,tickersf]=VerifySplit(seclist,s,e);

seclist='StockNames04132008';
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s.mat',seclist));
tickers=StockNames; clear StockNames
s=today-3;
e=today;

for i=1:size(tickers,1)
     iname=tickers{i,1};
cblp=bloomberg;
ms=fetch(cblp,iname,'GETDATA',{'EQY_SPLIT_DT'});
temp=ms.EQY_SPLIT_DT;
close(cblp), clear cblp
if temp>e||temp<s||isnan(temp)==1
     split(i,:)=[0 0];     
else split(i,:)=[i temp];
     
end
clear ms temp iname
disp(i)
end

clear i

if isempty(split(find(split(:,1)~=0)))==1
     splitf=0;
     tickersf=0;
     %disp('No splits found')
else splitf=split(find(split(:,1)~=0),:);
     %disp('New splits found.')
     tickersf=tickers(splitf(:,1));   
end


% xlswrite('C:\Users\Lorenzo\Documents\MATLAB\excel\SplitStockNames.xls',tickersf);
% xlswrite('C:\Users\Lorenzo\Documents\MATLAB\excel\SplitStockNumbers.xls',splitf);

if splitf~=0
    save(sprintf('C:\Users\Lorenzo\Documents\MATLAB\excel\SplitStocks-%s.mat',today),'tickersf');
    disp(sprintf('Split Check Done. %d splits found.',size(splitf,1)))
    tickersf
    disp('Proceeding with data download for split Stocks')
    GetBloombergData(729025,e,'dis',0,tickersf,{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'},'SplitStocks');


     
% clear, clc
disp('Finished data download. Proceeding with historical database update')

% 
sectype='Stocks';
s='01-Jan-1998';
e=datestr(today);
% 
% 
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Split%s-START%s-END%s.mat',sectype,s,e))
disp('new data for split stocks loaded')
% 
dsplit=BBGDATA;
clear BBGDATA
splittickers=tickers;
clear tickers filename
% 
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e))
disp('historical database loaded')
% 
dold=BBGDATA;
clear BBGDATA fieldlist
loc=xlsread('C:\Users\Lorenzo\Documents\MATLAB\excel\SplitStockNumbers.xls');loc(:,2)=[];
%b=dold;

for i=1:size(loc,1)
     tloc=loc(i);dold{1,tloc}=dsplit{1,i};
     clear tloc
end
clear i

BBGDATA=dold;

movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Split%s-START%s-END%s.mat',sectype,s,e),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
disp('old files archived')

clear dold dsplit
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e))
clear
else disp('No splits. Done!')
end

disp('Done!')


