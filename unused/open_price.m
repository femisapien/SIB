% 
% for i=1:size(StockNames,1)
% c=bloomberg;
% BBGDATA1{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '12-may-09', '12-may-09','dos');
% BBGDATA2{1,i} = fetch(c,StockNames{i,1},'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_OPEN'}, '12-may-09', '12-may-09','dos');
% close(c)
% clear c
% 
% save fulldata_051109_2
% disp(i)
% end
% clear i

for i=1:size(BBGDATA1,2)
    temp1=BBGDATA1{1,i};
    temp2=BBGDATA2{1,i};
    [a0 a1 a2]=intersect(temp1(:,1),temp2(:,1));
    if size(temp1,2)~=1
    temp1=[temp1(a1,:) temp2(a2,4)];
    end
    b{1,i}=temp1;
    clear temp* a0 a1 a2
    disp(i)
end
clear i
save fulldata_051109_2
exit