function out=NWR(high,low,w_n,w_w)
%calculates narrowest and widest range in a time series of length "window"
%inputs are high and low prices in vector form
%output is a binary matrix with 1 if the narrowest/widest range is the last
%observation and zero otherwise

range_n=high-low;
if length(range_n)>w_n, range_n(1:end-w_n,:)=[];end
[~, id_nr] = min(range_n);
nrRank = (length(range_n) - id_nr + 1) * ((length(range_n) - id_nr + 1) <= 7);

range_w=high-low;
if length(range_w)>w_w, range_w(1:end-w_w,:)=[];end
wr=max(range_w);

[~, idx] = max(your_series);
recencyRank = (length(your_series) - idx + 1) * ((length(your_series) - idx + 1) <= 10);

if wr==range(end,1)
   out(1,2)=1;
else out(1,2)=0;
end
    