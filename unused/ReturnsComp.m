function out=ReturnsComp(series,nl)
%Percentual returns with enhancements to see what happens within the period (nl)


for i=nl+1:size(series,1), 
    ret(i,1)=(series(i,1)-series(i-nl,1))/series(i-nl,1);
    a=series(i-nl:i,1);
    a=[a Returns(a,1,2)];
    a=[a [NaN;cumsum(a(2:end,2))]];
    o2(i,1)=nanmax(a(:,2));%single max
    o2(i,2)=nanmin(a(:,2));%single min
    o2(i,3)=nanmean(a(:,2));%mean
    o2(i,4)=nanstd(a(:,2));%std
    o2(i,5)=nansum(double((a(:,2)>0)))/length(a(:,2));%positives percent of times
    o2(i,6)=nansum(double((a(:,2)<0)))/length(a(:,2));%negatives percent of times
    o2(i,7)=nansum(a(a(:,2)>0,2));%sum of positives
    o2(i,8)=nansum(a(a(:,2)<0,2));%sum of negatives
    o2(i,9)=nanmax(a(:,3));%cum max
    o2(i,10)=nanmin(a(:,3));%cum min
    clear  a
end
clear i


out=[ret o2];
out(1:nl,:)=NaN;
     