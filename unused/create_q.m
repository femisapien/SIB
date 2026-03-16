for i=1:8
    load(sprintf('p%s.mat',num2str(i)));
    
    for j=1:size(BBGDATA,2)
        temp=BBGDATA{1,j};
        temp(:,7)=forward(temp(:,6),1);
        temp(:,7)=(temp(:,7)-temp(:,2))./temp(:,2);%gap
        temp(:,8)=Returns(temp(:,2),1,2);%percentual return
        RBBGDATA{1,j}=temp;
        clear temp;
    end
    clear j
    
    save(sprintf('q%s.mat',num2str(i)));
    clear *GGDATA
    disp(i)
end

    
    