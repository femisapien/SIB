%xMAxMinlast
for i=1:length(xMaxMin065)
    temp065=xMaxMin065{1,i};
%     temp260=xMaxMin260{1,i};
if length(temp065)<65,
    xMaxMinLast065c(i,:)=[0 0 0];
    xMaxMinLast065d(i,:)=[0 0];
else
    
    xMaxMinLast065c(i,:)=temp065(end,:);%Is Max Min or not?
    
    if isempty (find(temp065(:,2)>0))==1,
        xMaxMinLast065d(i,1)=0;
    else
        xMaxMinLast065d(i,1)=temp065(max(find(temp065(:,2)>0)),1);%Date of last Max
    end
    
    if isempty (find(temp065(:,3)>0))==1,
        xMaxMinLast065d(i,2)=0;
    else
        xMaxMinLast065d(i,2)=temp065(max(find(temp065(:,3)>0)),1);%Date of last Min
    end
    
    %Date of last Max and Min
end
    
%     xMaxMinLast260c(i,:)=temp260(end,:);
%     xMaxMinLast260d(i,:)=[temp260(max(find(temp260(:,2)>0)),1) temp260(max(find(temp260(:,3)>0)),1)];
    
    clear temp*
    disp(i)
end
clear i