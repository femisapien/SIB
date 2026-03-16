function out=cleaner(BBGDATA,col)
%eliminates data if one column has zero entry (row)

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    ind=find(temp(:,col)==0);
    if isempty(ind)==0
    temp(ind,:)=[];
    end
    out{1,i}=temp;
    clear temp ind
    disp(i) 
end
clear i