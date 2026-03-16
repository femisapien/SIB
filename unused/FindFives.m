function out=FindFives(series,five,order)
%find sequential occurences of a number in a sum of a 0-1 series
%the number is not necessarilly a 5
%this funtion will identify and record only ONE occurence, may be the first
%or the last
%    series is the 0-1 series to be sum and searched
%    five is the number to search for
%    order is 1 for the first occurence  found, -1 for the last

qs=sum(series);
fives=five:five:qs;
qcs=cumsum(series);
T=length(fives);

if order==1
     for i=1:T
          ff(i)=find(qcs==fives(i),1);
     end
elseif order==-1
     for i=1:T
          ff(i)=find(qcs==fives(i),1,'last');
     end
end
out=zeros(length(series),1);
out(ff)=1;
