function out=cutter(BBGDATA,enddate)
%cuts database up to a given point in time
%BBGDATA is the database
%enddate is the point, a string date 


e=datenum(enddate);

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    if isempty(find(temp(:,1)>e))==1
        B{1,i}=temp;
    else
        a=find(temp(:,1)>e,1);
        temp(a:end,:)=[];
        B{1,i}=temp;
    end
    clear temp
end
    
clear BBGDATA
out=B;
clear B i

for i=1:size(out,2)
    if isempty(out{1,i})==1,
        out{1,i}=out{1,1};
    end
end
clear i