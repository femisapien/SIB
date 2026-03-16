clear
clc
load top250
ind=BBGDATA{1,1};
   
    ind(isnan(ind(:,1)),:)=[];%date
    ind(isnan(ind(:,2)),:)=[];%close
    ind(isnan(ind(:,3)),:)=[];%volume
    ind(isnan(ind(:,4)),:)=[];%high
    ind(isnan(ind(:,5)),:)=[];%low
    ind(isnan(ind(:,6)),:)=[];%open

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,1)),:)=[];%date
    temp(isnan(temp(:,2)),:)=[];%close
    temp(isnan(temp(:,3)),:)=[];%volume
    temp(isnan(temp(:,4)),:)=[];%high
    temp(isnan(temp(:,5)),:)=[];%low
    temp(isnan(temp(:,6)),:)=[];%open
    [dlist, i_ind, i_temp]=intersect(ind(:,1),temp(:,1));%find intersection of dates between index and stock
    temp2=temp(i_temp,:);
    B{1,i}=temp2;
    StartEnd{i,1}=datestr(temp2(1,1));
    StartEnd{i,2}=datestr(temp2(end,1));
    clear temp* i_* dlist
    disp(i)
end
clear i ind
clc

    
