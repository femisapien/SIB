function out=ADX(close,high,low,w)
%calculates ADX indicator, as developed by J. Welles Wilder
%uses three vector series - close, high and low prices - and a window to
%calculate averages - w.
%NOTE: for w=14 needs 145 observations to match with Bloomberg values

UpMove=high-lagmatrix(high,1);
DownMove=lagmatrix(low,1)-low;

for i=1:size(UpMove,1)
if UpMove(i)>DownMove(i)&&UpMove(i)>0, DMPlus(i,1)=UpMove(i); else DMPlus(i,1)=0;end

if DownMove(i)>UpMove(i)&&DownMove(i)>0, DMMinus(i,1)=DownMove(i); else DMMinus(i,1)=0;end
end
clear i

clear *Move 

TR=TrueRange(close,high,low);
ATR=AvgTrueRange(TR,w);

fpp=sum(DMPlus(1:w,1))/w;
fpm=sum(DMMinus(1:w,1))/w;
DMP0=zeros(size(DMPlus,1),1);
DMM0=zeros(size(DMMinus,1),1);
DMP0(w+1,1)=fpp;
DMM0(w+1,1)=fpm;

for i=w+2:size(DMPlus,1)
     DMP0(i,1)=((w-1)*DMP0(i-1,1)+DMPlus(i,1))/w;
     DMM0(i,1)=((w-1)*DMM0(i-1,1)+DMMinus(i,1))/w;
end, clear i

clear DMPlus DMMinus TR fpp fpm 

DMP1=100*DMP0./ATR;
DMM1=100*DMM0./ATR;

clear DMP0 DMM0 ATR

DX=100*abs(DMP1-DMM1)./(DMP1+DMM1);
adxf=nansum(DX(1:2*w,1))/w;
adx0=zeros(size(DX,1),1);
adx0(2*w+1,1)=adxf;

for i=2*w+2:size(DX,1)
     adx0(i,1)=((w-1)*adx0(i-1,1)+DX(i,1))/w;
end, clear i

out=adx0;