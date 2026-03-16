w=65;

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,4)),:)=[];%highs
    temp(isnan(temp(:,5)),:)=[];%lows
    temp=[temp(:,1) temp(:,4)];
    
    if size(temp,1)<=w, 
        t1=max(temp(:,2));%max in period w
        t2=temp(find(temp(:,2)==t1),:);%value and date
    else
        T=size(temp,1);
        Q=floor(T/w);
        R=T-w*Q;
        for j=w:Q*w+R
            temp2=temp(j-w+1:j,:);
            t1=max(temp2(:,2));
             tt2=temp2(find(temp2(:,2)==t1),:);%value and date
             t2(j-w+1,:)=tt2(end,:);
            clear temp2 t1 T Q R
        end
        clear j
    end
    MAX{i,1}=t2;
    clear temp
    disp(i)
end
clear i w 
            
    