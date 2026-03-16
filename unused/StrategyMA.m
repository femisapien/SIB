function [out,stat]=StrategyMA(dates,series,map)
%function out=StrategyMA(dates,series,map)
%gives IN and OUT points of a strategy based on crossing Moving average UP and DOWN
%Returns points IN, points OUT
%series is a vector
%map is the parameter for the moving average

s1=ma(series,map);
s2=SCross(series,s1);
s3=Direction(series);
s4=Direction(s1);

I=s2.*double(s3==1).*double(s4==1);
O=s2.*double(s3==-1);

[out,stat]=TradeMatch(dates,series,I,O);


stat.MA_PARAMETER=map;

