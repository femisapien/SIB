function out=Legs(open,high,low,close,tol)
%verifies if candle has "normal" legs, ie, the same size
%tol in [0,100], 0 for perfect legs

[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);

if tol>100, tol=100;end
tol=tol/100;

test=abs(us-ls);
out=double(test<=tol).*double(tb>abs(rb));
