ma_search_range=260;
trade_hold_range=25;

for i=3:ma_search_range
signal=MA3CI(series,i,15,30,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
orets(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
% ostds(i,:)=[i sum(sum(stdevr))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
ps1=[orets(find(orets(:,2)==max(orets(:,2)),1),1) orets(find(orets(:,3)==max(orets(:,3)),1),1)]

for i=ps1(1)+3:ma_search_range+ps1(1)
signal=MA3CI(series,ps1(1),i,7,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretm(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pm1=[oretm(find(oretm(:,2)==max(oretm(:,2)),1),1) oretm(find(oretm(:,3)==max(oretm(:,3)),1),1)]

for i=pm1(1)+3:ma_search_range+pm1(1)
signal=MA3CI(series,ps1(1),pm1(1),i,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretl(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pl1=[oretl(find(oretl(:,2)==max(oretl(:,2)),1),1) oretl(find(oretl(:,3)==max(oretl(:,3)),1),1)]

for i=3:ma_search_range
signal=MA3CI(series,i,pm1(1),pl1(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
orets2(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
ps2=[orets2(find(orets2(:,2)==max(orets2(:,2)),1),1) orets2(find(orets2(:,3)==max(orets2(:,3)),1),1)]

for i=ps2(1)+3:ma_search_range+ps2(1)
signal=MA3CI(series,ps2(1),i,pl1(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretm2(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pm2=[oretm2(find(oretm2(:,2)==max(oretm2(:,2)),1),1) oretm2(find(oretm2(:,3)==max(oretm2(:,3)),1),1)]

for i=pm2(1)+3:ma_search_range+pm2(1)
signal=MA3CI(series,ps2(1),pm2(1),i,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretl2(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pl2=[oretl2(find(oretl2(:,2)==max(oretl2(:,2)),1),1) oretl2(find(oretl2(:,3)==max(oretl2(:,3)),1),1)]

for i=3:ma_search_range
signal=MA3CI(series,i,pm2(1),pl2(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
orets3(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
ps3=[orets3(find(orets3(:,2)==max(orets3(:,2)),1),1) orets3(find(orets3(:,3)==max(orets3(:,3)),1),1)]

for i=ps3(1)+3:ma_search_range+ps3(1)
signal=MA3CI(series,ps3(1),i,pl2(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretm3(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pm3=[oretm3(find(oretm3(:,2)==max(oretm3(:,2)),1),1) oretm3(find(oretm3(:,3)==max(oretm3(:,3)),1),1)]

for i=pm3(1)+3:ma_search_range+pm3(1)
signal=MA3CI(series,ps3(1),pm3(1),i,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretl3(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pl3=[oretl3(find(oretl3(:,2)==max(oretl3(:,2)),1),1) oretl3(find(oretl3(:,3)==max(oretl3(:,3)),1),1)]


for i=3:ma_search_range
signal=MA3CI(series,i,pm3(1),pl3(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
orets4(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
ps4=[orets4(find(orets4(:,2)==max(orets4(:,2)),1),1) orets4(find(orets4(:,3)==max(orets4(:,3)),1),1)]

for i=ps4(1)+3:ma_search_range+ps4(1)
signal=MA3CI(series,ps4(1),i,pl3(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretm4(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pm4=[oretm4(find(oretm4(:,2)==max(oretm4(:,2)),1),1) oretm4(find(oretm4(:,3)==max(oretm4(:,3)),1),1)]

for i=pm4(1)+3:ma_search_range+pm4(1)
signal=MA3CI(series,ps4(1),pm4(1),i,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretl4(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pl4=oretl4(find(oretl4(:,2)==max(oretl4(:,2))),1)


for i=3:ma_search_range
signal=MA3CI(series,i,pm4(1),pl4(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
orets5(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
ps5=[orets5(find(orets5(:,2)==max(orets5(:,2)),1),1) orets5(find(orets5(:,3)==max(orets5(:,3)),1),1)]

for i=ps5(1)+3:ma_search_range+ps5(1)
signal=MA3CI(series,ps5(1),i,pl4(1),2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretm5(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pm5=[oretm5(find(oretm5(:,2)==max(oretm5(:,2)),1),1) oretm5(find(oretm5(:,3)==max(oretm5(:,3)),1),1)]

for i=pm5(1)+3:ma_search_range+pm5(1)
signal=MA3CI(series,ps4(1),pm4(1),i,2,10);
[rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,1:1:trade_hold_range,1);
oretl5(i,:)=[i sum(sum(rets)) sum(sum(sharper))];
clear signal rets stdevr sharper BHPR BHPS
% disp(i)
end
clear i
pl5=[oretl5(find(oretl5(:,2)==max(oretl5(:,2)),1),1) oretl5(find(oretl5(:,3)==max(oretl5(:,3)),1),1)]