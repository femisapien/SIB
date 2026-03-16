function [us,rb,ls]=ConstructCandle2(open,low,high,last)
%calculate sizes of candle components relative to total size (high-low)
%percentual values, decimal scale (0-1)

ts=high-low;
us=high-last;
us=us./ts;

rb=last-open;
rb=rb./ts;

ls=open-low;
ls./ts;