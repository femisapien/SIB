function out=MultipleReturns(series,pers)
%function out=MultipleReturns(series,pers)
%calculates returns for a series in multiple time frames
%uses the function Returns(series,per(i),2)
%pers is a vector with periodicities
%example: out=MultipleReturns(series,[1;5;10;22;43;65;125;250]);


p=length(pers);

for i=1:p
    s=length(series);
    if s<pers(i)+5
       out(:,i)=zeros(s,1); 
    else
       out(:,i)=Returns(series,pers(i),2);
    end
end
clear i

