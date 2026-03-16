function out=Dragonfly(open,high,low,close,tol)
%verifies if days of a time series have the "Dragonfly" formation
%Ideal is high-close=0, but in real world a tolerance (tol) is allowed
%tol is a percentage, relative to close price. It can be entered in the interval [0,100]
%example tol=0.1 will be 0.1%

test=(high-close)./close;

if tol>100, tol=100;end
tol=tol/100;
aux=Doji(open,close,tol);
out=double(test<=tol).*aux;
