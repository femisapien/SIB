function out=substitute(BBGDATA,bad,good,whybad)
%substitutes bad column for good column based on whybad condition

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    ind=find(temp(:,bad)==whybad);
    if isempty(ind)==0
    ind=find(temp(:,bad)==whybad);
    sub=temp(ind,good);
    for j=1:size(sub,1)
        temp(ind(j),bad)=sub(j);
    end
    clear j
    end
    out{1,i}=temp;
    clear temp ind sub
    disp(i)
end

    
        