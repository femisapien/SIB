for j=1:size(out1,2)
temp=out1{1,j};
if size(temp,1)<500
    scores=zeros(size(temp,1),2);
else
    for i=501:size(temp)
        temp2=temp;
        temp2(i+1:end,:)=[];
        upto=temp2(end,1);
        temp2={temp2};
        scores(i-500,:)=MakeReportsThin4(temp2,upto);
        clear temp2 upto
        
    end
    clear i
end
    
SCORES1{1,j}=scores;
clear scores temp
end
clear j



    