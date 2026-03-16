function [STScore, M3Score, ST_STPD, M3_STPD, HIST_CONS, HIST_STPD, STAT]=ShortTermReport(BDI,DAILY);

disp('Short-Term Report Running')
for i=1:size(BDI,2)
    temp=BDI{1,i};
w1=1.0;% rsi
w2=1.4;% ma 26
w3=1.2;% macd 
w4=1.3;% td sequential
w5=1.0;% adx

p1=12;
p2=1;
p3=12;
p4=20;
p5=20;

r1b=20;
r1s=80;

%r2b>0
%r2s<0

%r3b>0
%r3s>0

%r4b=13
%r4s=13

r5b=22;
r5s=22;


%COLUMNS
% 1. TIME
% 2. OPEN
% 3. HIGH
% 4. LOW
% 5. LAST
% 6. VOLUME


% PART 1 - RSI(LAST,14)
rsi14=rsi_a(temp(:,5),14);
% 20 < RSI < 80 1 point buy and sell
% RSI > 80 0.5 point buy, zero point sell
% RSI < 20 0.5 point sell, zero point buy
bet=double(rsi14>20).*double(rsi14<80);
big=0.5*double(rsi14>80);
small=0.5.*double(rsi14<20);
b1=bet+big;
b1=mmin(b1,p1);
s1=bet+small;
s1=mmin(s1,p1);
% test_b=mmin(rsi14,p1);
% b1=double(test_b>r1b);
% test_s=mmax(rsi14,p1);
% s1=double(test_s<r1s);

%PART 2 - MA(LAST,26)
ma26=ma(temp(:,5),26);
masig=Returns(ma26,1,2);
b2=double(masig>0);
s2=double(masig<0);

%PART 3 - MACD(LAST,12,26)
[macd1,sig,macd2] = macdx(temp(:,5),12,26,9);
clear sig macd2
b3=double(macd1>0);
b3=mmax(b3,p3);
s3=double(macd1<0);
s3=mmax(s3,p3);

%PART 4 - TD SEQUENTIAL SETUP

out=TDSetup(temp(:,5),9,16,p4);
if out==1, b4=1;s4=0;
elseif out==-1, b4=0;s4=1;
else b4=0;s4=0;
end


%TD SEQUENTIAL COUNTDOWN - DISABLED
% [b4a,s4a]=TDSeqRough(temp(:,5),temp(:,3),temp(:,4));
% b4a=mmax(b4a,p4);
% s4a=mmax(s4a,p4);
% 
% t1=b4a+s4a;
% t1=double(t1~=2);
% 
% b4=b4a.*t1;
% s4=s4a.*t1;
% 
% clear b4a s4a t1

%PART 5 - ADX(LAST,HIGH,LOW,14)
adx14=ADX(temp(:,5),temp(:,3),temp(:,4),14);
b5=double(adx14<=r5b);
b5=mmax(b5,20);
s5=double(adx14<=r5s);
s5=mmax(s5,20);

STAT{1,i}=[rsi14 ma26 macd1 adx14];
HIST_STPD{1,i}=[w1*b1 w2*b2 w3*b3 w4*repmat(b4,size(b3)) zeros(size(b3)) w5*b5 w1*s1 w2*s2 w3*s3 w4*repmat(s4,size(s3)) zeros(size(s3)) w5*s5];
HIST_CONS{1,i}=[w1*b1+w2*b2+w3*b3+w4*repmat(b4,size(b3))+w5*b5 w1*s1+w2*s2+w3*s3+w4*repmat(s4,size(s3))+w5*s5];
ST_STPD(i,:)=HIST_STPD{1,i}(end,:);
STScore(i,:)=HIST_CONS{1,i}(end,:);

clear temp b* s* rsi14 ma26 macd1 adx14 macdsig masig test_*
%disp(i)
end
clear i
disp('Short-Term Report Done')

%to do model 3 shift the order of columns
for i=1:size(BDI,2)
    temp=BDI{1,i};
    BBGDATA{1,i}=[temp(:,1) temp(:,5) temp(:,6) temp(:,3) temp(:,4) temp(:,2)];
    clear temp
end, clear i
    
disp('Model 3 Report Running')
if size(BBGDATA,2)>=10
    range1=5;range2=30;
    tol1=1;tol2=1;
    cp=20;
    mp1=3;mp2=20;
    f=0.75;
    mp=13;
    dp=5;
    bp=3;bl=8;
    sigma=2;
    dcc=7;
    w1=1;w2=1.5;w3=1;w4=1;w5=1.5;
    [M3Score, M3_STPD]=Model3ReportN(BBGDATA,range1,range2,tol1,tol2,cp,mp1,mp2,f,mp,dp,bp,bl,sigma,dcc,w1,w2,w3,w4,w5);
else 
    range1=5;range2=30;
    tol1=1;tol2=1;
    cp=20;
    mp1=3;mp2=20;
    f=0.75;
    mp=13;
    dp=5;
    bp=3;bl=8;
    sigma=2;
    dcc=7;
    w1=1.375;
    w3=1.375;
    w4=1.375;
    w5=1.875;
    M3Score=Model3Report2N(BBGDATA,range1,range2,tol1,tol2,cp,mp1,mp2,f,mp,dp,bp,bl,sigma,dcc,w1,w3,w4,w5);
    M3_STPD=0;
end

for i=1:size(DAILY,2)
    nwr(i,:)=NWR(DAILY{1,i}(:,4),DAILY{1,i}(:,5),7);
end

ST_STPD=[nwr ST_STPD];


disp('Model 3 Report Done')
%M3_STPD=0;M3Score=0;