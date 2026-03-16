function out=Gravestone(open,high,low,close,tol)
%verifies if days of a time series have the "Gravestone" formation
%Ideal is low-close=0, but in real world a tolerance (tol) is allowed
%tol is a percentage, relative to close price. It can be entered in the interval [0,100]
%example tol=0.1 will be 0.1%

test=(close-low)./close;

if tol>100, tol=100;end
tol=tol/100;
aux=Doji(open,close,tol);
out=double(test<=tol).*aux;