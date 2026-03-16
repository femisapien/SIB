function [acc,dist,as,ds,ratio]=EnAccDist(prices,volumes,dsum)
% calculates acculumations and distributions for a series od prices and
% volumes and measures the strength of both measures by the percentage
% change in each quantity. 
% dsum is the number of days to accumulate 

if size(prices,1)<2,error('the series is not long enough');end
if size(prices,1)~=size(volumes,1),error('price and volume sizes do not match');end
if size(prices,1)<dsum, error('the series is not long enough to sum');end


dp=diff(prices);
dv=diff(volumes);

for i=1:length(dp)
    if dp(i)<=0, acc(i,1)=0; else acc(i,1)=1;end
end

for i=1:length(dp)
    if dp(i)>=0, dist(i,1)=0; else dist(i,1)=-1;end
end

for i=1:length(dv)
    if dv(i)<=0, iv(i,1)=0; else iv(i,1)=1;end
end

acc=[0;acc];
dist=[0;dist];
iv=[0;iv];

acc=acc.*iv;
dist=dist.*iv;

rp=Returns(prices,1,2);
rv=Returns(volumes,1,2);

S=abs(rp)./rv;

acc=acc.*S;
dist=abs(dist.*S);
acc(isnan(acc))=0;
dist(isnan(dist))=0;
as=sum(acc(dsum+1:end));
ds=sum(dist(dsum+1:end));
ratio=as./ds;





