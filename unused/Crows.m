function out=Crows(open,high,low,close)
%ATTENTION: Function needs at least three observations

if length(open)<3, error('Insufficient Observations'),end


[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);
lagrb1=lagmatrix(rb,1);
lagrb2=lagmatrix(rb,2);
laghigh2=lagmatrix(high,2);
laglow2=lagmatrix(low,2);

stars=Star(open,high,low,close);
lagstar=lagmatrix(stars,1);

test1=double(sign(lagrb2)~=sign(lagrb1));
test2=double(sign(lagrb1)==sign(rb));
test3=double(abs(lagstar)==1);

test=test1.*test2.*test3;

tp=double(lagrb2>0);
tm=-1*double(lagrb2<0);

sp=double(high<laglow2);
sm=double(low>laghigh2);

tp=tp.*sp;
tm=tm.*sm;
t=tp+tm;

out=test.*t;


