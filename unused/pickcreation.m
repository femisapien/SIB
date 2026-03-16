for i=1:size(pickdata,2), dates{i,1}=pickdata{1,i}(:,1);end,clear i
dates=cell2mat(dates);
udates=unique(dates);
last=[udates nan(size(udates,1),size(pickdata,2))];
volume=[udates nan(size(udates,1),size(pickdata,2))];
high=[udates nan(size(udates,1),size(pickdata,2))];
low=[udates nan(size(udates,1),size(pickdata,2))];
     
for i=1:size(pickdata,2)
     t=pickdata{1,i};
     [j,big,small]=intersect(udates,t(:,1));
     clear j
     last(big,i+1)=t(small,2);
     volume(big,i+1)=t(small,3);
     high(big,i+1)=t(small,4);
     low(big,i+1)=t(small,5);
     clear big small t
     disp(i)
end
clear i
     