function [sr,rp,retp,rm,retm,summary]=runs(series)

ret=[0;(series(2:end,1)-series(1:end-1,1))./abs(series(1:end-1,1))];
rplus=double(ret>0);
rminus=double(ret<0);
rflat=double(ret==0);

for i=1:length(rplus)-1
     ri(1,1)=rplus(1,1);
     if rplus(i+1,1)==0
        ri(i+1,1)=0;
     else ri(i+1,1)=ri(i,1)+rplus(i+1,1);
     end
end
clear i

for i=1:length(ri)-1
     if ri(i+1,1)==0
          rp(i,1)=ri(i,1);
     else rp(i,1)=0;
     end
end
     clear i ri
    
rp=[rp;rplus(end,1)];

for i=1:size(rp,1)
if rp(i)==0, 
     retp(i,1)=0;
     retp(i,2)=0;
else retp(i,1)=(series(i)-series(i-rp(i)))/series(i-rp(i));
     if i<size(rp,1)
        retp(i,2)=(series(i+1)-series(i))/series(i);
     else retp(i,2)=0;
     end
end
end
clear i

for i=1:length(rminus)-1
     ri(1,1)=rminus(1,1);
     if rminus(i+1,1)==0
        ri(i+1,1)=0;
     else ri(i+1,1)=ri(i,1)+rminus(i+1,1);
     end
end
clear i


for i=1:length(ri)-1
     if ri(i+1,1)==0
          rm(i,1)=ri(i,1);
     else rm(i,1)=0;
     end
end
     clear i ri
    
rm=[rm;rminus(end,1)];

for i=1:size(rm,1)
if rm(i)==0, 
     retm(i,1)=0;
     retm(i,2)=0;
else retm(i,1)=(series(i)-series(i-rm(i)))/series(i-rm(i));
     if i<size(rm,1)
        retm(i,2)=(series(i+1)-series(i))/series(i);
     else retm(i,2)=0;
     end
end
end
clear i


a=tabulate([rp;rm]);a=a(2:end,1:2);
b=tabulate(rp);b=b(2:end,1:2);
c=tabulate(rm);c=c(2:end,1:2);
summary.Nobs=length(rm);
summary.MaxPositive=max(rp);
summary.MaxNegative=max(rm);
summary.CountAll=a;
summary.CountPositive=b;
summary.CountNegative=c;

w=[rp retp];
w(find(w(:,1)==0),:)=[];
q=unique(w(:,1));
for i=1:size(q)
wt=w(find(w(:,1)==q(i)),2);
wts(i,1)=q(i);
wts(i,2)=size(wt,1);
wts(i,3)=nanmax(wt);
wts(i,4)=nanmin(wt);
wts(i,5)=nanmean(wt);
wts(i,6)=nanmedian(wt);
wts(i,7)=nanstd(wt);
clear wt
end
clear i
summary.StatsPositives=wts;
clear wts

for i=1:size(q)
wt=w(find(w(:,1)==q(i)),3);
wts(i,1)=q(i);
wts(i,2)=size(wt,1);
wts(i,3)=nanmax(wt);
wts(i,4)=nanmin(wt);
wts(i,5)=nanmean(wt);
wts(i,6)=nanmedian(wt);
wts(i,7)=nanstd(wt);
clear wt
end
clear i
summary.StatsNextDayPositives=wts;
clear wts

clear q w

w=[rm retm];
w(find(w(:,1)==0),:)=[];
q=unique(w(:,1));
for i=1:size(q)
wt=w(find(w(:,1)==q(i)),2);
wts(i,1)=q(i);
wts(i,2)=size(wt,1);
wts(i,3)=nanmax(wt);
wts(i,4)=nanmin(wt);
wts(i,5)=nanmean(wt);
wts(i,6)=nanmedian(wt);
wts(i,7)=nanstd(wt);
clear wt
end
clear i
summary.StatsNegatives=wts;
clear wts

for i=1:size(q)
wt=w(find(w(:,1)==q(i)),3);
wts(i,1)=q(i);
wts(i,2)=size(wt,1);
wts(i,3)=nanmax(wt);
wts(i,4)=nanmin(wt);
wts(i,5)=nanmean(wt);
wts(i,6)=nanmedian(wt);
wts(i,7)=nanstd(wt);
clear wt
end
clear i
summary.StatsNextDayNegatives=wts;
clear wts

clear q w

sr=rp+(-1).*rm;


