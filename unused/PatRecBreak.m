function out=PatRecBreak(data,window,f,n,v,dir)

% data is the data series, low or high prices
% window is the time frame to compare and search for breakouts
% f is the tightness factor, how many standard deviations away from the mean
% n is the number of previuos points "almost hit" to characterize the break
% v is the number of days in which two breaks cannot occur
% dir is the direction, 1 for break up or -1 for break down

%returns a series

% example: out=PatRecBreak(highs,260,3,3,20,1)

% window=260;
% f=3;
% n=3;
% v=20;
if size(data,1)<window+10
     out=zeros(size(data,1));
elseif dir==1
for i=window+1:size(data,1)
     temp=data(i-window:i,1);
     M=max(temp);
     tdiff=M-temp;
     avg=nanmean(tdiff.*double(tdiff>0));
     sig=nanstd(tdiff.*double(tdiff>0));
     cut=avg-f*sig;
     bound=cut-(tdiff.*double(tdiff>0));
     %put something to prevent counting adjacent days
%      prev=msum(bound,3);
%      prev=prev.*double(prev==1);
%      bound=bound.*prev;
     bound=sum(bound.*double(bound>0));
     if bound>=n
          out(i,1)=1;
     else
          out(i,1)=0;
     end
     clear M avg sig temp tdiff cut bound prev
end
clear i f window n 
out=[out(2:end,:);0];
cut=msum(out,v);
cut=cut.*double(cut==1);
out=out.*cut;
clear cut v

elseif dir==-1
for i=window+1:size(data,1)
     temp=data(i-window:i,1);
     M=min(temp);
     tdiff=temp-M;
     avg=nanmean(tdiff.*double(tdiff>0));
     sig=nanstd(tdiff.*double(tdiff>0));
     cut=avg-f*sig;
     bound=cut-(tdiff.*double(tdiff>0));
     %put something to prevent counting adjacent days
%      prev=msum(bound,3);
%      prev=prev.*double(prev==1);
%      bound=bound.*prev;
     bound=sum(bound.*double(bound>0));
     if bound>=n
          out(i,1)=1;
     else
          out(i,1)=0;
     end
     clear M avg sig temp tdiff cut bound prev
end
clear i f window n
out=[out(2:end,:);0];
cut=msum(out,v);
cut=cut.*double(cut==1);
out=out.*cut;
clear cut v     
end

     