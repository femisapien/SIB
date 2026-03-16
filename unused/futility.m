function out=Futility(dMa10,dp)
dma10b=dMa10;
dma10b(dma10b(:,3)~=1,:)=[];

dma10s=dMa10;
dma10s(dma10s(:,3)~=-1,:)=[];

for i=1:size(dma10b)
    horse=dp;
    ib=find(horse(:,1)==dma10b(i,1));
    is=find(horse(:,1)==dma10s(i,1));
    horse=horse(ib:is,2);
    min10(i,1)=min(horse);
    max10(i,1)=max(horse);
    maxd10(i,1)=max(horse)-min(horse);
    clear ib is horse
end
    clear i
    
    out=[max10 min10 maxd10];