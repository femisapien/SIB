function msum=msum(series,lag)

series(isnan(series))=[];
srows=size(series,1);
window=0:1:lag;%-1;
fill=zeros(lag,1);
for i=1:srows-lag
     msum(i,1)=sum(series(i+window));
end
msum=[fill;msum];