function [rets,stdevr,sharper,BHPR,BHPS]=BST(series,signal,range,td)
%Binary Strategy Testes
%series is the price history
%signal is the signal series, can only contain [-1, 0, 1]
%range is the range of days to test. A single value will test one duration
%a vector will test all the containing values
%td is the trade direction to test returns
%td 0 for both directions
%td=1 for long trades
%td-1 for short trades

if size(range,1)==1, range=range';end

lt=find(signal(:,1)==td);
if isempty(lt)==1
    rets=0;
    stdevr=0;
    sharper=0;
    BHPR=0;
    BHPS=0;
else
lts=size(lt);
for i=1:lts
    start=series(lt(i,1),1);
for j=1:size(range,1)
    ind=lt(i,1)+range(j,1);
    if ind>size(series,1),ind=size(series,1);end
finish=series(ind,1);
retrange(j,1)=100*(finish-start)/start;
if j>1
    r=Returns(series(lt(i,1):ind,1),1,2);
stdev(j,1)=100*nanstd(r).*sqrt(260);
else stdev(j,1)=1;
end
sharpe(j,1)=retrange(j,1).*stdev(j,1);
clear finish
end


retsignal{:,i}=retrange;
retstd{:,i}=stdev;
retsharpe{:,i}=sharpe;
clear start
end
clear i j
rets=cell2mat(retsignal);
sharper=cell2mat(retsharpe);
stdevr=cell2mat(retstd);
for i=1:size(rets,2),BHPR(i,1)=find(rets(:,i)==max(rets(:,i)),1);end
for i=1:size(sharper,2),BHPS(i,1)=find(sharper(:,i)==max(sharper(:,i)),1);end
end