function out=DeleteRows(BBGDATA)

for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};
     temp(end,:)=[];
     out{1,i}=temp;
     clear temp;
end
