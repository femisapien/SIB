function out=Lo(series,lag)

m=mmin(series(:,2),lag);

for i=1:size(m,1), 
    if series(find(series(:,2)==m(i,1)),1)==series(i,1)
       out(i,1)=1;
    else out(i,1)=0;
    end;
end