function out=xCreateVector(BDATA,column1,column2)
tind=BDATA{1,1}(:,1);%key to perform join. dates of s&p
tind=array2table(tind,'VariableNames',{'dates0'});
% column1=1;
% column2=2;

for i=1:length(BDATA)
    tempjoin=[BDATA{1,i}(:,column1) BDATA{1,i}(:,column2)];%columns to join
    tempjoin=array2table(tempjoin,'VariableNames',{'dates' 'joinvar'});
    
    
    tjoined=outerjoin(tind,tempjoin,'type','left','LeftKeys',1,'RightKeys',1, ...
        'LeftVariables','dates0','RightVariables','joinvar');
    tjoined=table2array(tjoined);
  TJ(:,i)=tjoined(:,2);
  clear tempjoin tjoined

    
    disp(i)
end

clear i tind
out=[BDATA{1,1}(:,1) TJ];
clear TJ