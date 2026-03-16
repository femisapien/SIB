function [HR,LR]=HiLoReport(BBGDATA,day,lags)
% lags=260;
% day=datestr(today);
for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};
     tdates=temp(:,1);
     thighs=temp(:,4);
     tlows=temp(:,5);
     [th,tl]=NewHiLo(tdates,thighs,tlows,day,lags);
     HR(i,:)=th;
     LR(i,:)=tl;
     clear t*
     disp(i)
end