function out=Hi(series,lag)

M=mmax(series(:,2),lag);

for i=1:size(M,1), 
    if series(find(series(:,2)==M(i,1)),1)==series(i,1)
       out(i,1)=1;
    else out(i,1)=0;
    end;
end