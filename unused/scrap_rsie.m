spx_ref=BBGDATA{1,1};
spx_ref=spx_ref(:,1:2);

for i=1:1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    f=temp(1,1);
    tempspx=spx_ref;
    tempspx(find(tempspx(:,1)<f),:)=[];
    [commondates,itemp,ispx]=intersect(temp(:,1),tempspx(:,1));
    tdata=[commondates temp(itemp,2) tempspx(ispx,2)];
    SRSIE{1,i}=rsie(tdata(:,2),tdata(:,3),14);
    clear temp* tdata f itemp ispx commondates 
    RSIE(i,1)=SRSIE{1,i}(end,1);
    disp(i)
end
clear i
    
   