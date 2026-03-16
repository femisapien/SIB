s='01-jan-2002';
e='13-feb-2009';

for i=1:size(StockNames,1)
tname=StockNames{i,1};    
c=bloomberg;
if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
BBGDATA{1,i} = fetch(c,tname, 'HISTORY', {'PX_LAST';'PX_HIGH';'PX_LOW'}, s, e,'dos');
close(c)
clear c tname
save e2002
disp(i)
end
clear i



