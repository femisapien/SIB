function rsi2=rsi2(series,w,w1,w2)
%rsi2 calculates rsi and weighs runs
%w is the rsi parameter
%w1 is the rsi weight
%w2 is the "runs" weight

for i=2:size(series),
    sret(i-1,1)=series(i)-series(i-1);
end,
clear i

sup=sret>=0;
sdown=sret<0;sdown=sdown*(-1);

retup=sup.*sret;

retdown=sdown.*sret;


fup=sum(retup(1:w,1))/w;

fdown=sum(retdown(1:w,1))/w;

rsfirst=fup/fdown;

rsifirst=100-(100/(1+rsfirst));

   
retup2=zeros(size(retup,1),1);

retdown2=zeros(size(retdown,1),1);

retup2(w+1,1)=fup;

retdown2(w+1,1)=fdown;

for i=w+2:size(sret,1)
     retup2(i,1)=((w-1)*retup2(i-1,1)+retup(i,1))/w;
     retdown2(i,1)=((w-1)*retdown2(i-1,1)+retdown(i,1))/w;
end
clear i


rs=retup2./retdown2;
rsi=100-(100./(1+rs));rsi=[NaN;rsi];


[rp,retp,rm,retm,summary]=runs(series);
clear retp retm summary


frun=rp+rm;
frun=abs(frun);

ww=[-12,-0.4709241010; ...
    -11,-0.3518201990; ...
    -10,-0.2272975230; ...
     -9,-0.1322689750; ...
     -8,-0.0765538060; ...
     -7,-0.0398225260; ...
     -6,-0.0208386370; ...
     -5,-0.0098919880; ...
     -4,-0.0037822310; ...
     -3,-0.0028003050; ...
     -2,-0.0020729530; ... 
     -1,-0.0008728220; ...
      1,0.00047277900; ...
      2,0.00134560100; ...
      3,0.00254573200; ...
      4,0.00509146500; ...
      5,0.00967378300; ...
      6,0.02102047500; ...
      7,0.03705858800; ...
      8,0.06760737500; ...
      9,0.11143033800; ...
     10,0.18183801900; ...
     11,0.28483107200; ...
     12,0.41124486300; ...
     13,0.51914754300];


for i=1:size(ww,1),
    frun(find(frun==ww(i,1)),2)=ww(i,2);
end
clear i

rsi2=w1.*rsi+w2.*frun(:,2);

