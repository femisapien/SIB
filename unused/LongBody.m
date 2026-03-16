function out=LongBody(open,high,low,close)


[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);

out=double(abs(rb)>(us+ls));
