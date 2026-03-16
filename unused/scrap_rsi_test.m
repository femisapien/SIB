w=14;
w1=0.6;
w2=1-w1;


ibmrsi=rsi(prices(:,1),w);
korsi=rsi(prices(:,2),w);
spxrsi=rsi(prices(:,3),w);

ibmrsi2=rsi2(prices(:,1),w,w1,w2);
korsi2=rsi2(prices(:,2),w,w1,w2);
spxrsi2=rsi2(prices(:,3),w,w1,w2);

ibmrsie=rsie(prices(:,1),prices(:,3),w);
korsie=rsie(prices(:,2),prices(:,3),w);

ibmrsie2=rsie2(prices(:,1),prices(:,3),w,w1,w2);
korsie2=rsie2(prices(:,2),prices(:,3),w,w1,w2);