function out=FollowThruDays(last,low,volume,RetThres,Window,FtPd)

%Identifies Follow Thru days 
%INPUTS
%last: series closing prices
%low: series low prices
%volume: series traded volume
%RetThres: Minimum return to characterize FT day
%FtPd: # of days between 1st rally attempt and FT day

%volume condition
vc=sign(Returns(volume,1,2));

%1st price condition (above a threshold)
pc1=Returns(last,1,2);
for i=1:length(pc1)
    if pc1(i,1)>=RetThres,temp(i,1)=1;else temp(i,1)=0;end
end
pc1=temp;
clear temp i;

%1st low condition
lc1=mmin(low,25);
for i=2:length(lc1)
    if lc1(i,1)==lc1(i-1,1),temp(i,1)=0;else temp(i,1)=1;end
end
lc1=temp;
clear temp i

%first rally atempt
fra1=SimpleDistAcc(1,last,volume,Window);


%creating all necessary conditions
fra2=msum(fra1,Window);
fra3=msum(pc1,Window);
f1=fra2;f1(f1<2,:)=0;f1(f1~=0,:)=1;%there's an approximation here. I guarantee that potential FT day is an accumulation but not necessarily fra
f2=fra3;f2(f2<FtPd,:)=0;f2(f2~=0,:)=1;
f3=lc1;f3(f3==0,:)=100;f3(f3~=100,:)=0;f3(f3==100,:)=1;

%output
out=pc1.*fra1.*f1.*f2.*f3;

    































