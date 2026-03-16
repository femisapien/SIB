function [LAST,NAMES,COUNT,ALL]=Search(BBGDATA,StockNames,bound,type,adjust,penny)
% search for a given pattern or value in a cell of data for a set of securities, adapted to bloomberg BBGDATA format
%INPUTS
%    BBGDATA --> cell with data
%    bound --> the limit for the values to be returned in a search, like all absolute resturns > bound
%    type --> condition. To be expanded. Now type=1 to search over returns for absolute vaules above bound
%    adjust --> 1 if data comes from traditional bloomberg data unit, zero otherwise
%
%OUTPUTS
%    LAST --> matrix with the last verified condition date and corresponding value
%    COUNT --> vector with how many times each security hit the condition
%    ALL --> cell listing all dates and values for hits

x=bound;
type=0;

for i=1:size(BBGDATA,2)%calculate penny condition
    temp=BBGDATA{1,i};
    if adjust==1, temp(:,3:end)=[];end
    temp(isnan(temp(:,2)),:)=[];
    pavg(i,1)=nanmean(temp(:,2));
    B2{1,i}=temp;
    clear *temp
end
clear i
BBGDATA=B2;
clear B2;

if penny~=0
pavg=find(pavg>=penny);
BBGDATA=BBGDATA(:,pavg);
StockNames=StockNames(pavg,:);
end


for i=1:size(BBGDATA,2)%calculate returns
    temp=BBGDATA{1,i};
    rtemp=[temp(:,1) Returns(temp(:,2),1,2)];
    R{1,i}=rtemp;
    clear *temp
end
clear i

for i=1:size(BBGDATA,2)%check condition
    temp=R{1,i};
    ab=find(abs(temp(:,2))>x);
    if isempty(ab)==1
       ab=[0 0];
    else
        ab=[temp(ab,1)-693960 temp(ab,2)];
    end
    AR{1,i}=ab;
    clear ab temp
end
clear i
ALL=AR;

for i=1:size(AR,2)%count hits
    temp=AR{1,i};
    if size(temp,1)==1&&temp(1,1)==0
       COUNT(i,1)=0;
    else
       COUNT(i,1)=size(temp,1);
    end
    clear temp
end
clear i

for i=1:size(AR,2)%extract last values
     LAST(i,:)=AR{1,i}(end,:);
end
clear i
NAMES=StockNames;





