function out=DDSell(dds,nd,tconst)
%find sell signals based on distribution days
%dds is the series of distribution days, as calculated with DD function
%nd is the number of distribution days to characterize a sell
%tconst is the window on which the DD's will be counted, moving


cond=msum(dds,tconst);
fives=FindFives(dds,nd,1);
out=double(cond>=nd).*fives;