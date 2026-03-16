c=bloomberg;
snew='01-Jan-2008';%<<---
enew='09-Jun-2015';%<<---
for i=1:length(StockNames)
BBGDATA1{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, snew, enew,'dos');
BBGDATA2{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_OPEN'}, snew, enew,'dos');

disp(i)
end
close(c)
clear c

for i=1:size(BBGDATA1,2)
    temp1=BBGDATA1{1,i};
    temp2=BBGDATA2{1,i};
    [a0 a1 a2]=intersect(temp1(:,1),temp2(:,1));
    if size(temp1,2)~=1
    temp1=[temp1(a1,:) temp2(a2,4)];
    end
    BBGDATA{1,i}=temp1;
    clear temp* a0 a1 a2
    disp(i)
end
clear i BBGDATA1 BBGDATA2
