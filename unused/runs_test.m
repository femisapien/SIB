tic
for i=1:size(data,2)
    temp=data(:,i);
    temp(isnan(temp),:)=[];
    [p,m,s]=runs(temp);
    mm3(i,1)=s.MaxPositive;
    mm3(i,2)=s.MaxNegative;
    mm3(i,3)=s.Nobs;
    clear temp s p m
end
clear i
toc