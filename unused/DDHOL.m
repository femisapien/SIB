function [heavy, heavys, original,originals, light, lights]=DDHOL(date,last,open,volume,mavp,tspan)
% function to check if a security is in distribution
%calculates total distribution days for a security using three definitions,
%given by 4 conditions
% A)  last(t)<last(t-1)
% B)  volume(t)>volume(t-1)
% C)  volume(t)>MA(volume,mavp)
% D)  last(t)<open(t)
%
%    HEAVY: A+B+C
% ORIGINAL: A+B
%    LIGHT: B+C+D
%parameters are:
%last: last price
%open: open price
%volume: traded volume
%mavp: window to calculate moving average of volume
%tspan: window to count number of distribution days

if size(last,1)<=5,
    heavy=0;
    original=0;
    light=0;
end
if size(last,1)<=mavp
    mavp=size(last,1)-5;
end

lastd=last;
laglast=[0;last(1:end-1,1)];
last=[0;last(2:end,1)];

lagvol=[0;volume(1:end-1,1)];
volume=[0;volume(2:end,1)];
mavol=ma(volume,mavp);

%A
atest=last-laglast;
atest=double(atest<0);

%B
btest=volume-lagvol;
btest=double(btest>0);

%C
%POTENTIAL PROBLEM: HAVE TO CUT FISRT mavp DAYS
ctest=volume-mavol;
ctest=double(ctest>0);

%D
dtest=lastd-open;
dtest=double(dtest<0);

heavys=atest.*btest.*ctest;
originals=atest.*btest;
lights=btest.*ctest.*dtest;

heavy=sum(heavys(end-tspan+1:end,1));
original=sum(originals(end-tspan+1:end,1));
lights=sum(light(end-tspan+1:end,1));




