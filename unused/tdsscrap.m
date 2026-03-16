function out=FTD(close,low,aw,sw,md,f)
aw=80;
f=2;
md=3;
sw=120;
retc=Returns(close,1,2);
avgretc=ma(retc,aw);
avgretcf=f*avgretc;


%c1=ret > 0
%c2=low forward > low t
%c3=ret(t+3) > avg ret(t-80:t)

c1=double(retc>0);

%move condition2 three days up (remove 3 obs, put 3 zeros)
low2=low;
low2(1:md,:)=[];
low2=[low2;zeros(md,1)];
c2=double(low2>low);

%same for condition3
c3=double(retc>avgretcf);
c3(1:md,:)=[];
c3=[c3;zeros(md,1)];

out=c1.*c2.*c3;