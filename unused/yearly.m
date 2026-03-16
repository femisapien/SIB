fields='PX_LAST';
period={'yearly','calendar'};
sdate='01-jan-2012';
edate='31-dec-2019';

c=blp;
for i=1:length(StockNames)
iName=StockNames{i,1};

iData=history(c,iName,fields,sdate,edate,period);
BBGDATAY{1,i}=iData;
clear iData iName


disp(i)
end
close(c)
clear i  fields period c