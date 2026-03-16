for i=1:8
    load(sprintf('part%s.mat',num2str(i)));
    out1=cleaner(BBGDATA,3);
    out2=substitute(out1,6,5,0);
    clear BBGDATA
    BBGDATA=out2;
    clear out*
    
    
    for j=1:size(BBGDATA,2),
    w(j,1)=size(BBGDATA{1,j},1);
    end
    clear j

w2=find(w<2);
BBGDATA(:,w2)=[];
    
save(sprintf('p%s.mat',num2str(i)),'BBGDATA');
disp(i)

end
clear i

