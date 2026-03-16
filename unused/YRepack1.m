function out=YRepack1(data)

for i=1:size(data,2)
    test=data{1,i};
    test=sortrows(test,1);
    test=[test test(:,7)./test(:,5)];
    test=[test(:,1) test(:,7) test(:,6) test(:,3).*test(:,8) test(:,4).*test(:,8) test(:,2).*test(:,8)];
    out{1,i}=test;
    clear test
    disp(i)
    
end
    
    