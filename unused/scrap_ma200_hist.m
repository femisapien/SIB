for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp=temp(:,2);
    temp(isnan(temp),:)=[];
    if size(temp,1)<=210
        test{1,i}=0;
    else
        test{1,i}=(temp(:,1)-ma(temp(:,1),200))./ma(temp(:,1),200);
    end
    clear temp;
    disp(i)
end


temp=test{1,1};
for i=1:size(test,2)
temp2=test{1,i};
temp=[temp;temp2];
clear temp2
end
clear i
a=tabulate(temp);