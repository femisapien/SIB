function out=LongShadow(open,high,low,close,stol)
%verifies one-sided long shadow
%stol is how many times one shadow shouold exceed the other

[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);

test1=double(us>stol*ls);%upper shadow is longer
test2=-1*double(ls>stol*us);%lowr shadow is longer
test3=LongBody(open,high,low,close);
test3=double(test3==0);

out=(test1+test2).*test3;