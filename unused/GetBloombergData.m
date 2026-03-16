function GetBloombergData=GetBloombergData(sdate,fdate,cdata,listtype,seclist,fieldlist,filename)
%sdate: start date, matlab format
%fdate: finish date, matlab format
%cdata: characteristics, namely: 
     %frequency ('d', 'w', 'm','q','y')
     %days 
     %'o' omit all days for which there is no data
     %'i' include all trading days
     %'a' include all calendar days
     %missing data
     %'b' use bloomberg default
     %'s' repeat previous valid entry
     %'n' report missing data as NaN
     % cdata should look like this: 'dis' to catch daily data, all weekdays and
     % repeat last values for missing observations
     
%listtype: binary. 0 to use matlab variable or type the security name on
%the function command (IN CELL FORMAT, BETWEEN {}) or 1 to process list from excel file.

%seclist: list of securities. If listype=0 type the security names as strings. If
%listtype=1 then typee the name of the excel file to be processed, as a
%string, giving the full path.

%fieldlist: type or import from file.
%filename: provide a filename to store downloaded data, in a .mat file. If
%filename=0 fields will be saved under default name

%EXAMPLE: GetBloombergData(728295,today,'dis',1,'StockNames2.xls',{'PX_LAST';'RSI_14D'},0)
%STOCKS:GetBloombergData(today,today,'dis',1,'C:\Users\Lorenzo\Documents\MATLAB\excel\StockNames.xls',{'PX_LAST';'RSI_14D'},0)
%OTHERSECS:
%GetBloombergData(today,today,'dis',1,'C:\Users\Lorenzo\Documents\MATLAB\excel\OtherSecuritiesNames.xls',{'PX_LAST';'RSI_14D'},0)

s=datestr(sdate); e=datestr(fdate); clear fdate sdate

if listtype==1,  
     [n,tickers]=xlsread(seclist);
else tickers=seclist;
     clear n
end


for i=1:size(tickers,1)
    cblp=bloomberg;
if isconnection(cblp)==1, disp('Connected!'), else disp('Not Connected'), end
    ticker=tickers{i,1};
    BBGDATA{1,i}=fetch(cblp,ticker,'HISTORY',fieldlist,s,e,cdata);
    clear ticker
    save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/temp%sBBGdataFrom%sTo%s.mat',filename,s,e))
    close(cblp); clear cblp
    disp(i)
end
clear i

clear cdata listtype seclist n 
if filename~=0
     
     save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',filename,s,e))
else
     save(sprintf('BBGdataFrom%sTo%s.mat',s,e))  
end
     
delete((sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/temp%sBBGdataFrom%sTo%s.mat',filename,s,e)))


disp('Done!')
