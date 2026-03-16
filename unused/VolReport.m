function out=VolReport(BBGDATA,p)
% p is the number of days to calculate vol

mmaster=BBGDATA{1,1};
mmata=nanmean(mmaster(:,2));%all time average
mmats=nanstd(mmaster(:,2));%all time std
mmacv=mmats/mmata;%cv
mmacd=mmats*mmats/mmata;%cdisp
mma05=ma(mmaster(:,2),p);%moving average 5 days
mmstd05=mstd(mmaster(:,2),p);%moving std 5 days
mcv05=mmstd05./mma05;%cv 5 days
%mcd05=mmstd05.*mmstd05./mma05;%cdisp 5 days


for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};

ata=nanmean(temp(:,2));%all time average
ats=nanstd(temp(:,2));%all time std
%sig1=ata+ats;%1sigma plus
sig2=ata+2*ats;%2sigma plus
sig3=ata+3*ats;%3sigma plus
%acv=ats/ata;%cv
%acd=ats*ats/ata;%cdisp
ma05=ma(temp(:,2),p);%moving average 5 days
mstd05=mstd(temp(:,2),p);%moving std 5 days
cv05=mstd05./ma05;%cv 5 days
%cd05=mstd05.*mstd05./ma05;%cdisp 5 days
%int1sig05=double(ma05>sig1);
int2sig05=double(ma05>sig2);int3sig05=double(ma05>sig3);%compare with  intervals 5d
mx=max(mstd05);%max point
mxd=max(temp(find(mstd05==mx),1));%find max date
%Compare with master
qt=mcv05;
q=(size(qt,1)-size(cv05,1));
if q>0,qt(1:abs(q),:)=[];
elseif q<0,cv05(1:abs(q),:)=[]; 
end
cvc05=cv05-qt;
mxc=max(cvc05);%max point
mxdc=max(temp(find(cvc05==mxc),1));%find max date

%Report!
%VOL TODAY // VOL 5D // VOL 10D // CV 5D // CV 10D // > 1SIG? // > 2SIG? // > 3SIG? // MAX VOL // MAX VOL DATE // MAX DIFF // MAX DIFF DATE
rrr(i,:)=[mstd05(end) cv05(end) cvc05(end) int2sig05(end) int3sig05(end) mx mxd-693960 (mstd05(end)-mx)/mx mxc mxdc-693960];
clear temp ma* mstd* *sig05 *sig10 mx* mn* cv* cd* sig* at* ac* q*
disp(i)
end
clear i mm* mc* md* master
out=rrr;