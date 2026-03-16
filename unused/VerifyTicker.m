%function [sproblem,msg,msg2,tickers,tickers2]=VerifyTicker(tickers);
%search bloomberg for ticker changes and replace them, if they exist, in security lists
%only one input, sectype, and automatically loads the prevailing security
sectype='Stocks';
[n,t,r]=xlsread('C:/Users/Lorenzo/Documents/MATLAB/excel/MktStatusList.xls'); clear n t

for i=1:size(tickers,1)
     iname=tickers{i,1};
cblp=bloomberg;
if isconnection(cblp)==1,disp('Connected');else, disp('Not Connected');end
ms=fetch(cblp,iname,'GETDATA', {'MARKET_STATUS'});
temp=ms.MARKET_STATUS;
for j=1:size(r,1)
     if isempty(cell2mat(strfind(temp,char(r{j,2}))))==1
        f(j)=0;
     else f(j)=j;
     end
     f=max(f);
end
clear j
status{i,1}=f;
close(cblp)
clear cblp ms temp f
% disp(i)
end
status=cell2mat(status);
clear i

if isempty(find(status~=2))==1
     msg='All tickers are Active. No problems, no replacement needed.';
     sproblem=0;
else
aux=status(find(status~=2));
aux2=find(status~=2);
for i=1:size(aux,1)%catches all status not ACTIVE
     sproblem{i,1}=[tickers{aux2(i,1),1} {aux2(i,1),1} r(find(cell2mat(r(:,1))==aux(i,1)),:)];
     
end
clear i
clear aux*
msg='There are tickers in abnormal situation. check cell sproblem for more information.';
end


if isempty(find(status==39))==1
     msg2='There is no ticker change. No replacement needed.';
     s39=0;
else
aux=status(find(status==39));
aux2=find(status==39);
for i=1:size(aux,1)%catches all status not ACTIVE
     s39{i,1}=[tickers{aux2(i,1),1} {aux2(i,1),1} r(find(cell2mat(r(:,1))==aux(i,1)),:)];
end
end     
clear i
clear aux*
if s39~=0;
for i=1:length(s39)
      iname=s39{i,1}{1,1};
cblp=bloomberg;
%if isconnection(cblp)==1,disp('Connected');else, disp('Not Connected');end
ms=fetch(cblp,iname,'GETDATA', {'EQY_FUND_TICKER'});
newticker{i,1}=sprintf('%s Equity',char(ms.EQY_FUND_TICKER));
tickers2{s39{i,1}{1,2},1}=newticker{i,1};
clear ms iname
end 
clear i
msg2='Ticker change(s) found. The necessary replacements were made to original ticker list.';
end





tickers2=tickers;   



xlswrite(sprintf('C:/Users/Lorenzo/Documents/MATLAB/excel/%sNames.xls',sectype),tickers2,'Sheet1','A1');
disp(msg)
disp(msg2)


 