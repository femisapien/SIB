function out=FirstLastLongShort(series,cond,dir,p)
%find the first or last occurence (if any) of a condition that is fresh in a series
%series is the object of analysis. NaN's are not removed, since search returns position and works with NaN's
%cond is a numeric representation of the condition. possible values are:
%    1 for "equal" on int and "not equal" on the previous observations
%    2 for "not equal" on int and "equal" on the previous observations
%    3 for "less than" on int and "greater than or equal to" on the previous observations
%    4 for "less than or equal to" on int and "greater than" on the previous observations
%    5 for "greater than" on int and "less than or equal to" on the previous observations
%    6 for "greater than or equal to" on int and "less than" on the previous observations
%dir is the direction of search.
%    1 for last (hot)
%   -1 for first (cold)
%p is the parameter to search for


if dir==-1
if cond==1
   if isempty(find(series==p))==1,out=0;else out=find(series==p,1);end  
elseif cond==2
   if isempty(find(series~=p))==1,out=0;else out=find(series~=p,1);end    
elseif cond==3
   if isempty(find(series<p))==1,out=0;else out=find(series<p,1);end      
elseif cond==4
   if isempty(find(series<=p))==1,out=0;else out=find(series<=p,1);end         
elseif cond==5
   if isempty(find(series>p))==1,out=0;else out=find(series>p,1);end     
elseif cond==6
   if isempty(find(series>=p))==1,out=0;else out=find(series>=p,1);end       
end
elseif dir==1
     if cond==1
   if isempty(find(series==p))==1,out=0;else out=find(series==p,1,'last');end  
elseif cond==2
   if isempty(find(series~=p))==1,out=0;else out=find(series~=p,1,'last');end    
elseif cond==3
   if isempty(find(series<p))==1,out=0;else out=find(series<p,1,'last');end      
elseif cond==4
   if isempty(find(series<=p))==1,out=0;else out=find(series<=p,1,'last');end         
elseif cond==5
   if isempty(find(series>p))==1,out=0;else out=find(series>p,1,'last');end     
elseif cond==6
   if isempty(find(series>=p))==1,out=0;else out=find(series>=p,1,'last');end       
     end
end
     
     