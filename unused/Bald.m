function out=Bald(open,high,low,close)

[us,rb,ls,tb,mb]=ConstructCandle(open,high,low,close);

test1=double(us==0);
test2=double(ls==0);

out=test1.*test2;
