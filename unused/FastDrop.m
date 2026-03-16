function out=FastDrop(series,ul,dp,ll,llflag)

% series is the one to be searched. This function automatically eleiminates NaN's
% ul is the upper limit or "drop from"
% dp is the drop parameter or "drop to". Considers also drops below dp. 
% ll is the lower limit or "drop until". 
% llflag is a flag to choose between apply the ll to all series or only to after finding the ul
     %llflag=0 to search the whole series
     %llflag=1 to search only after ul is found

series(isnan(series),:)=[];
T=length(series);
llcond=0;



if isempty(find(series>=ul,1))==1
     out=-1;
else
     pul=find(series>=ul,1);
     series2=series(pul:end);
     
     if isempty(find(series<=dp,1))==1
          out=-1;
     else pdp=find(series2<=dp,1);
     end
end

if llflag==0,
          llcond=sum(series<=ll);
     else llcond=sum(series2<=ll);
end
if llcond~=0, out=-1;else out=pdp;end