load('I:\101510\database\lists\SL150615.mat')
idx=[51
1494
1546
1631
1671
1773
2039
2171
2414
2577
2599
2824
2989
3099
3326
3362
3370
3466
3592
3632
3786
3854
3929
3988
4176
4489
4501
4512
4617
4642
4668
4974
5062
5157
5308
];
StockNames=StockNames(idx,:);
c=bloomberg;
snew='01-Jan-2008';%<<---
enew='19-Aug-2015';%<<---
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
    BBGDATA_FIX{1,i}=temp1;
    clear temp* a0 a1 a2
    disp(i)
end
clear i BBGDATA1 BBGDATA2
