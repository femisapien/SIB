
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,2)),:)=[];
    temp(isnan(temp(:,4)),:)=[];%take all nans for high and low prices to assure uniformity
    temp(isnan(temp(:,5)),:)=[];
    if size(temp,1)<=p%trick to prevent errors due to small series
        temp=zeros(p+10,size(temp,2));
    end

 H(i,:)=FindHighLow(temp(:,4),temp(:,5),temp(:,1),p);
 L(i,:)=FindHighLow(temp(:,4),temp(:,5),temp(:,1),p);
 clear temp
end
H=H(:,1);
L=L(:,2);

UH = pivottable(H(:,1), 1, 1,@sum);
UH=[UH(:,1) UH(:,2)./UH(:,1)];
UH(:,1)=UH(:,1)+693960;
DH=[D zeros(size(D))];
for i=1:size(UH,1),DH(find(DH(:,1)==UH(i,1)),2)=UH(i,2),end;

UL = pivottable(L(:,1), 1, 1,@sum);
UL=[UL(:,1) UL(:,2)./UL(:,1)];
UL(:,1)=UL(:,1)+693960;
DL=[D zeros(size(D))];
for i=1:size(UL,1),DL(find(DL(:,1)==UL(i,1)),2)=UL(i,2),end;