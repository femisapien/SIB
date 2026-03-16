
function [out,stat]=TradeMatch(dates,series,I,O)
%function out=TradeMatch(I,O)
%matches entry and exit points of a given trading strategy
%I and O should be vectors, but not necessarilly the same length



%eliminate consecutive entries
for i=2:length(I),
    if I(i-1)==1,I2(i,1)=0;
    else I2(i,1)=I(i);
    end;
end; clear i


O2=O;

%then find ones
I3=find(I2==1);
O3=find(O2==1);


%then match I and O
for i=1:length(I3)
t=O3-I3(i);%difference between exit points and each entry point
t=double(t>0);%find positives, ie, the ones with exit AFTER entry
t=find(t==1,1);%get only the first one
if isempty(t)==0
O4(i,1)=O3(t);
else O4(i,1)=length(I);
end
clear t
end; clear i

out=[I3 O4];

for i=2:size(out,1),
    if(out(i,2)==out(i-1,2)),
        out(i,3)=1;end;
end; clear i

out(out(:,3)==1,:)=[];
out(:,3)=[];

out(:,3)=(series(out(:,2))-series(out(:,1)))./series(out(:,1));

out(:,4)=out(:,2)-out(:,1);
out(:,5)=dates(out(:,1));
out(:,6)=dates(out(:,2));

stat.n=length(out(:,3));
stat.sumret=sum(out(:,3))*100;
stat.avgret=nanmean(out(:,3))*100;
stat.medret=median(out(:,3))*100;
stat.stdret=nanstd(out(:,3))*100;
stat.maxret=nanmax(out(:,3))*100;
stat.minret=nanmin(out(:,3))*100;
stat.avgdur=round(nanmean(out(:,4)));
stat.maxdur=nanmax(out(:,4));
stat.mindur=nanmin(out(:,4));
stat.BHsumret=100*(series(end)-series(1))/series(1);
stat.BHavgret=nanmean(Returns(series,1,2))*100;
stat.BHmedret=median(Returns(series,1,2))*100;
stat.BHstd=nanstd(Returns(series,1,2))*100;
stat.SR=stat.avgret/stat.stdret;
stat.BHSR=stat.BHavgret/stat.BHstd;
