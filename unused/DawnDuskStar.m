function out=DawnDuskStar(open,high,low,close)
%Evening and morning stars
if length(open)<3, error('Insufficient Observations'),end


[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);
lagrb1=lagmatrix(rb,1);
lagrb2=lagmatrix(rb,2);


%bull or bear
tp=double(sign(rb)>sign(lagrb2));
tm=double(sign(rb)<sign(lagrb2));

t=tp+tm;

%gaps
st=abs(Star(open,high,low,close));
lagst=lagmatrix(st,1);

s=st.*lagst;

%size
sz1=double(abs(lagrb1)<abs(lagrb2));
sz2=double(abs(lagrb1)<abs(rb));

z=sz1.*sz2;

%mid point
lagmb2=lagmatrix(mb,2);
mp=double(close>lagmb2);
mm=double(close<lagmb2);
m=mp+mm;

out=t.*s.*z.*m;
