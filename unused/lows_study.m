load e2002.mat
BBGDATA(:,4409)=[];
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    told=temp(find(temp(:,1)<=731946),:);%from 2002 to 31-dec-2003
    mold=min(told(:,4));
    tnew=temp(find(temp(:,1)>=733652),:);%from 01-sep-2008 until now
    mnew=min(tnew(:,4));
    measure(i,1)=(mnew-mold)/mold;
    if measure(i,1)<-0.15
        broke15(i,1)=1;
    else
        broke15(i,1)=0;
    end
    if mnew<mold
        broken(i,1)=1;        
    else 
        broken(i,1)=0;
    end
    clear temp mold mnew tnew told
    disp(i)
end
clear i
    clc