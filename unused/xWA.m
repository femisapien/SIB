function out=xWA(BBGDATA,method)
%method: 0 both nearest and cumsum, nearest first
%        1 only nearest
%        2 only cumsum

%xWeeklyAggregator
%xMM --> test minmax series

tic
% %1. Exclude ADR
% dVector=xMM{1,1}(:,1);%create dates based on SPX trading
% xMM(:,find(main==0))=[];
% mainStocks=StockNames;
% mainStocks(find(main==0),:)=[];%keep track of included stocks


%2. Create weekly
for i=1:length(BBGDATA)
    temp=BBGDATA{1,i};
    temp1=fints(temp);
    if method==2,
    tempw2=toweekly(temp1,'CalcMethod','CumSum'); %returns sum of all hits during week
    tempw2=fts2mat(tempw2,1);
    tempw=tempw2;% sum max, sum min
    xMMw{1,i}=tempw;
    clear temp*
    
    elseif method==1
    tempw1=toweekly(temp1);%conversion returns 'nearest' weekly value
    tempw1=fts2mat(tempw1,1);
    tempw=tempw1;%nearest max, nearest min
    xMMw{1,i}=tempw;
    clear temp*
    
    else
    tempw1=toweekly(temp1);%conversion returns 'nearest' weekly value
    tempw2=toweekly(temp1,'CalcMethod','CumSum'); %returns sum of all hits during week
    tempw1=fts2mat(tempw1,1);
    tempw2=fts2mat(tempw2,1);
    tempw=[tempw1 tempw2(:,2:end)];%nearest max, nearest min, sum max, sum min
    xMMw{1,i}=tempw;
    clear temp*
    end
    
%     disp(i)
end
clear i
out=xMMw;
    toc