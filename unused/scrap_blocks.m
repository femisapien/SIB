clear temp i e r s blocks* t f
days=unique(artdt);

for i=1:size(days,1)
     target=days(i);
     found=find(artdt(:,1)==target);
     daycut=[dt(found) px(found)];
     d=floor(datenum(daycut(1,1)));
     dl=d+0.3958;
     du=d+0.667;
     daycut(find(daycut(:,1)<dl),:)=[];
     daycut(find(daycut(:,1)>du),:)=[];
     blocks{1,i}=daycut;
     
     clear d dl du daycut target found
end
clear i

blocks(:,63)=[];
for i=1:140,t(i,1)=size(blocks{1,i},1);end, clear i
e=mode(t);
for i=1:size(blocks,2)
     temp=blocks{1,i};
     s=size(temp,1);
     r=e-s;
     f=temp(1,:);
     if r>0, temp=[repmat(f,r,1); temp];
     elseif r<0, temp(1:abs(r)-1,:)=[];
     end
     clear s r f
     blocks2(:,i)=temp(:,2);
     clear temp
end
clear i t e

for i=1:size(blocks2,2)
     temp=blocks2(:,i);
     at=mean(temp);
     st=std(temp);
     temp2=(temp-at)./st;
     blocks3(:,i)=temp2;
     blocks4(:,i)=cumsum(temp2);
     clear temp* at st
end
clear i