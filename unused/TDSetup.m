function out=TDSetup(close,p,cp,range)
%finds a sequence of Demark Setups up to p (generally 9)
%cp in the cancel/recycle parameter (generally 16)
%range is the number of periods to look back in search for the sequence


t=double((close-lagmatrix(close,4))<0)+(-1)*double((close-lagmatrix(close,4))>0);
tp=double(t>0);
tm=double(t<0);

for i=2:size(tp,1)
    if tp(i)==1,tpc(i,1)=tp(i)+tpc(i-1);else tpc(i,1)=0;end
end, clear i

for i=2:size(tm,1)
    if tm(i)==1,tmc(i,1)=tm(i)+tmc(i-1);else tmc(i,1)=0;end
end, clear i

tpcr=tpc(end-range+1:end,:);
if isempty(find(tpcr==p))==1
    buy=0;
else
    buy=max(find(tpcr==p));
end
if max(tpcr)>=16, buy=0;end %recycle

tmcr=tmc(end-range+1:end,:);
if isempty(find(tmcr==p))==1
    sell=0;
else
    sell=max(find(tmcr==p));
end
if max(tmcr)>=16, sell=0;end %recycle

if buy>sell, out=1;
elseif sell>buy, out=-1;
else out=0;
end

