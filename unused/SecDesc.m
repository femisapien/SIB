function out=SecDesc(StockNames,field)
%1 for name
%2 for sector
%3 for price
%4 for market cap


if field==1

for i=1:size(StockNames,1)
cblp=bloomberg;
ticker=StockNames{i,1};
temp=fetch(cblp,ticker,'GETDATA', {'NAME'});
out{i,1}=temp.NAME; clear temp ticker;close(cblp); clear cblp
disp(i)
end, clear i

elseif field==2
for i=1:size(StockNames,1)
cblp=bloomberg;
ticker=StockNames{i,1};
temp=fetch(cblp,ticker,'GETDATA', {'INDUSTRY_SECTOR'});
out{i,1}=temp.INDUSTRY_SECTOR; clear temp ticker; close(cblp); clear cblp
disp(i)
end, clear i
    
elseif field==3
for i=1:size(StockNames,1)
cblp=bloomberg;
ticker=StockNames{i,1};     
temp=fetch(cblp,ticker,'GETDATA', {'PX_LAST'});
out{i,1}=temp.PX_LAST;clear temp ticker;close(cblp); clear cblp
disp(i)
end, clear i
    
elseif field==4  
for i=1:size(StockNames,1)
cblp=bloomberg;
ticker=StockNames{i,1};
temp=fetch(cblp,ticker,'GETDATA', {'CRNCY_ADJ_MKT_CAP','EQY_FUND_CRNCY'});
if strcmp(temp.EQY_FUND_CRNCY,'KRW')~=1
   curncyadj=strcat(temp.EQY_FUND_CRNCY,'USD Curncy');
   temp2=fetch(cblp,curncyadj,'GETDATA', {'PX_LAST'});
   out{i,1}=temp2.PX_LAST*temp.CRNCY_ADJ_MKT_CAP/1000000;
else
   out{i,1}=temp.CRNCY_ADJ_MKT_CAP/1000000;
end
clear temp* curncyadj ticker;close(cblp); clear cblp;
disp(i)
end, clear i
end
