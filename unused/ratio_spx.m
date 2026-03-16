disp('calcualting ratio between security and SPX')
for i=1:size(BBGDATA,2)
    spx=BBGDATA{1,1};
    temp=BBGDATA{1,i};
    [dlist, indp, tempp]=intersect(spx(:,1),temp(:,1));%equalizes dates with index, since difference is required
    temp=temp(tempp,:);%load security data in common dates
    spx=spx(indp,:);%the same for index data
    BBGDATAr{1,i}=[dlist temp(:,2:end)./spx(:,2:end)];
    
    disp(i)
end

