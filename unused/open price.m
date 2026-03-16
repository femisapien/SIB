c=bloomberg;
BBGDATA1 = fetch(c,StockNames,'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-jan-08', '30-apr-09','dos');
BBGDATA2 = fetch(c,StockNames,'HISTORY',{'PX_LAST';'PX_OPEN'}, '01-jan-08', '30-apr-09','dos');
close(c)
clear c

for i=1:size(BBGDATA1,2)
    temp1=BBGDATA1{1,i};
    temp2=BBGDATA2{1,i};
    BBGDATA{1,i}=[temp1, temp2(:,3)];
    clear temp*
end
clear i