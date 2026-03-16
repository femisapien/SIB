function out=HighLowGBD(BBGDATA,w)
% %finds, for each period of w (days, weeks, etc) the date the asset made new
% %high or new low


% if ycut~=0
%      for i=1:size(BBGDATA,2)
%           temp=BBGDATA{1,i};
%           temp(temp(:,1)<=ycut,:)=[];
%           B2{1,i}=temp;
%           clear temp
%      end
%      clear i
%      clear BBGDATA
%      BBGDATA=B2;
%      clear B2 
% end



for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,4)),:)=[];%highs
    temp(isnan(temp(:,5)),:)=[];%lows
    temp=[temp(:,1) temp(:,4) temp(:,5)];

    
    if size(temp,1)<=w, 
        t1h=max(temp(:,2));%max in period w
        tH=temp(find(temp(:,2)==t1h),:);%value and date
        t1l=min(temp(:,3));%max in period w
        tL=temp(find(temp(:,3)==t1l),:);%value and date
    else
        T=size(temp,1);
        Q=floor(T/w);
        R=T-w*Q;
        for j=w:Q*w+R
            temp2=temp(j-w+1:j,:);
            t1h=max(temp2(:,2));
            t1l=min(temp2(:,3));
             tt2h=temp2(find(temp2(:,2)==t1h),1);%value and date
             tt2l=temp2(find(temp2(:,3)==t1l),1);%value and date
             t2h(j-w+1,:)=tt2h(end,:);
             t2l(j-w+1,:)=tt2l(end,:);
            clear temp2 t1 T Q R
        end
        clear j
        t2h=unique(t2h);
        t2h=[t2h ones(size(t2h))];
        t2l=unique(t2l);
        t2l=[t2l ones(size(t2l))];
    end
    H{i,1}=t2h;
    L{i,1}=t2l;
    
    
    clear temp
    disp(i)
end
clear i w 
out=[H L];

% mm=cell2mat(MAX);
% mm(:,2)=[];
% mmm=unique(mm);
% 
% m4= pivottable(mm, 1, [], 1, @sum);
% m4(:,3)=m4(:,2)./m4(:,1);
% m4=cell2mat(m4);
% m4(:,3)=m4(:,2)./m4(:,1);
            
    