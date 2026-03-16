function fast=FastDropRise4(SRSI,dir)
if dir==-1
for i=1:size(SRSI,2)
    temp=SRSI{1,i}; 
    a1=min(temp(:,2));
    a2=max(temp(:,2));
    if a1>25,fast(i,:)=zeros(1,3);
    elseif a2>70,fast(i,:)=zeros(1,3);
    else
         x2=double(find(temp(:,2)>=44)>min(find(temp(:,2)<=25))).*double(find(temp(:,2)>=44));
         x2(find(x2(:,1)==0))=[];
         if isempty(x2)==1,
              fast(i,:)=zeros(1,3);
         else x2=min(x2);
         fast(i,1)=1;
         fast(i,2)=temp(x2,1);
         fast(i,3)=x2-min(find(temp(:,2)==a1));
         end
    end
    clear a* temp x
end
clear i
elseif dir==1
    for i=1:size(SRSI,2)
    temp=SRSI{1,i}; 
    a1=max(temp(:,2));
    a2=min(temp(:,2));
    if a1<75,fast(i,:)=zeros(1,3);
    elseif a2<30,fast(i,:)=zeros(1,3);
    else
         x2=double(find(temp(:,2)<=56)>min(find(temp(:,2)>=75))).*double(find(temp(:,2)<=56));
         x2(find(x2(:,1)==0))=[];
         if isempty(x2)==1,
              fast(i,:)=zeros(1,3);
         else x2=min(x2);
         fast(i,1)=1;
         fast(i,2)=temp(x2,1);
         fast(i,3)=x2-min(find(temp(:,2)==a1));
         end
    end
    clear a* temp x
end
clear i 
end