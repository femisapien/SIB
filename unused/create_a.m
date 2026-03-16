
for i=1:8
    load(sprintf('q%s.mat',num2str(i)));
    a=0;
    for j=1:size(RBBGDATA,2)
        temp=[RBBGDATA{1,j}(:,7).*double(RBBGDATA{1,j}(:,8)~=0)];
        temp(find(temp==0))=[];
        a=[a;temp];
        clear temp;
        disp(j)
    end
    clear j
    
    save(sprintf('a%s.mat',num2str(i)),'a');
    clear *GGDATA  a
    disp(i)
end