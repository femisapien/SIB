function [b,v]=Screen(series,rel,type,ll,ul,n)
%screen a series for a given setup match
%inputs
% series, from which nan's are removed
% rel, a number to name a condition
%    1 for "equal" on int and "not equal" on the previous observations
%    2 for "not equal" on int and "equal" on the previous observations
%    3 for "less than" on int and "greater than or equal to" on the previous observations
%    4 for "less than or equal to" on int and "greater than" on the previous observations
%    5 for "greater than" on int and "less than or equal to" on the previous observations
%    6 for "greater than or equal to" on int and "less than" on the previous observations
% type, the relation to search for
%    1 for "interval". returns positive to all values in series that are on
%    the interval specified by ll and ul. if ll=ul the screen is unbounded
%    in one side
%    2 for "count". counts how many values in series match the relation
%    3 for "first". finds the first n values matching relation.
%    4 for "last". finds the last n values matching relation.
%    5 for "all. finds all  values matching relation.
%    6 for "in-out". splits series in two parts, 1:n-1 and n:end and search
%    for symmetrical matches of rel on the two parts
%
%outputs:
% b a binary series with ones in the matches (except when type=2, in this
% case b will be a scalar)
% v a series with the values of series in the positions where b=1

series(isnan(series))=[];

if type==1
     if rel==1,     q=double(series==ll);
     elseif rel==2, q=double(series~=ll);
     elseif rel==3, q=double(series>ll).*double(series<=ul);
     elseif rel==4, q=double(series>=ll).*double(series<=ul);
     elseif rel==5, q=double(series>ll);
     elseif rel==6, q=double(series>=ll);
     end

elseif type==2
     if rel==1,     q=double(series==ll);
     elseif rel==2, q=double(series~=ll);
     elseif rel==3, q=double(series<ll);
     elseif rel==4, q=double(series<=ll);
     elseif rel==5, q=double(series>ll);
     elseif rel==6, q=double(series>=ll);
     end
     qs=sum(q);

elseif type==3
     q=zeros(size(series));
     if rel==1,     ff=find(series==ll,n,'first');
     elseif rel==2, ff=find(series~=ll,n,'first');
     elseif rel==3, ff=find(series<ll,n,'first');
     elseif rel==4, ff=find(series<=ll,n,'first');
     elseif rel==5, ff=find(series>ll,n,'first');
     elseif rel==6, ff=find(series<=ll,n,'first');
     end
     if isempty(ff)==0, q(ff)=1; end
elseif type==4
     q=zeros(size(series));
     if rel==1,     ff=find(series==ll,n,'last');
     elseif rel==2, ff=find(series~=ll,n,'last');
     elseif rel==3, ff=find(series<ll,n,'last');
     elseif rel==4, ff=find(series<=ll,n,'last');
     elseif rel==5, ff=find(series>ll,n,'last');
     elseif rel==6, ff=find(series<=ll,n,'last');
     end
     if isempty(ff)==0, q(ff)=1; end
elseif type==5
     q=zeros(size(series));
     if rel==1,     ff=find(series==ll);
     elseif rel==2, ff=find(series~=ll);
     elseif rel==3, ff=find(series<ll);
     elseif rel==4, ff=find(series<=ll);
     elseif rel==5, ff=find(series>ll);
     elseif rel==6, ff=find(series<=ll);
     end
     if isempty(ff)==0, q(ff)=1; end
elseif type==6
     if length(series)<=int
          q=-2.*ones(size(series));
     else
          old=series(1:end-n-1);
          new=series(n:end);
          if rel==1
               oldsum=sum(old==p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new==p);
               q=o*newsum;
          elseif rel==2
               oldsum=sum(old~=p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new~=p);
               q=o*newsum;
          elseif rel==3
               oldsum=sum(old<p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new<p);
               q=o*newsum;
          elseif rel==4
               oldsum=sum(old<=p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new<=p);
               q=o*newsum;
          elseif rel==5
               oldsum=sum(old>p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new>p);
               q=o*newsum;
          elseif rel==6
               oldsum=sum(old>=p);if oldsum>0,o=0;else o=1;end
               newsum=sum(new>=p);
               q=o*newsum;
          end
     end
end

if type==2, b=qs;v=q;
else b=q; v=series.*q;
end
     
          
             
     
