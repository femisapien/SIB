% w1=0.5;
% w2=0.5;
% w3=0.5;
% w4=1;
% w5=1;
% w6=0.5;
% w6=0.5;
% w7=0.5;
% w8=0.5;
% w9=0.5;
% w10=0.5;
% w11=0.5;
% w12=1;
% 
% 
% for i=1:length(W)
%     temp=W{1,i};
%     temp(isnan(temp(:,1)),:)=[];
%     temp(isnan(temp(:,2)),:)=[];
%     temp(isnan(temp(:,4)),:)=[];
%     temp(isnan(temp(:,5)),:)=[];
   
    
    %RSI
   
    %parameters
    rsip1=14;
    rsipl=75;
    rsips=25;
    rsiw1=80;
    rsiw2=5;
    trsi=rsi(temp(:,2),rsip1);
    
    %longs and shorts
    x75=double(trsi>=rsipl);
    x25=double(trsi<=rsips);
    
    %longs and shorts in 80 days
    m8075=mmax(x75,rsiw1);
    m8025=mmax(x25,rsiw1);
    
    %hot longs
    h75=mmax(x75,rsiw2);
    h75=h75.*(1-m8025);
    
    %hot shorts
    h25=mmax(x25,rsiw2);
    h25=h25.*(1-m8075);
    
    
    
    %MACD
    
    %parameters
    nper1=12;
    nper2=26;
    npersig=9;
    
    %creation of weekly series
    dc=temp(find(weekday(temp(:,1))==weekday(today)),:);
    d6=temp(find(weekday(temp(:,1))==6),:);
    
    %macd calculation
    [macd1,sig,macd2d] = macdx(dc(:,2),nper1,nper2,npersig);
    clear macd1 sig
    
    [macd1,sig,macd26] = macdx(d6(:,2),nper1,nper2,npersig);
    clear macd1 sig
    
    %macd cross
    scd=Scross(macd2d,zeros(size(macd2d)));%has to cross zero
    scd=[dc(:,1) scd];
    scdf=[temp(:,1)  zeros(size(temp(:,1)))];
    [C,Ad] = intersect(temp(:,1),dc(:,1));
    clear C
    scdf(Ad,2)=1;
    clear Ad scd 
    
    sc6=Scross(macd26,zeros(size(macd26)));%has to cross zero
    sc6=[d6(:,1) sc6];
    sc6f=[temp(:,1) zeros(size(temp(:,1)))];
    [C,A6] = intersect(temp(:,1),d6(:,1));
    clear C
    sc6f(A6,2)=1;
    clear A6 sc6 
    
    
    %macd direction
    did=Direction(macd2d);did=[dc(:,1) did];
    [C,Ad] = intersect(temp(:,1),dc(:,1));
    clear C
    scdf(Ad,2)=1;
    di6=Direction(macd26);di6=[dc(:,1) di6];
    
    
    
    