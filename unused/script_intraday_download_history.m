 cd('G:\101510\')
load database/lists/IntraStocks120511


if hour(now)<16,tt=today-1;else tt=today;end
warning off
c=bloomberg;
if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
for i=1:size(StockNames,1)

BDI{1,i} = fetch(c,StockNames{i,1},'TIMESERIES',{Sdate,Edate},60);
%BDI{1,i} = fetch(c,StockNames{i,1},'TIMESERIES',{'09/01/2011','12/02/2011'},60);
DAILY{1,i}=fetch(c,StockNames{i,1}, 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, tt-31, tt,'dos');
disp(i)
end,clear i c tt

for i=1:size(BDI,2)
    temp=BDI{1,i};
    if size(temp,2)==2,temp=BDI{1,1000};end
    temp(:,[6 7])=[];    B{1,i}=temp;
    clear temp
end, clear i BDI
BDIi=B;clear B



save database/LastIntraday1K