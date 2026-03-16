for i=1:length(StockNames)

warning off
c=blp;
%if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
BBGDATA{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, s, e,'dos');
BBGDATA22{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_OPEN'}, s, e,'dos');

disp(i)

%save temp
end

save data_2011_28