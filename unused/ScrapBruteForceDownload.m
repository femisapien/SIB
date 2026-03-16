for i=1:length(StockNames)
tic
c=bloomberg;
if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
BBGDATA1{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, s, e,'dos');
BBGDATA2{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_OPEN'}, s, e,'dos');
close(c)
clear c
disp(i)
toc

end
total=toc;
