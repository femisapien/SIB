function out=MAC(series,per,bnd,dir)
%compares the current value of SERIES with the moving average over PER points
%can be used to compare with other intervals based on moving average and standard deviation according to BND
%    bnd = 0 --> compares with ma only
%    bnd = 1 --> compares with ma +/- one std
%    bnd = 2 --> compares with ma +/- two std
%    bnd = 3 --> compares with ma +/- three std
%    bnd = 4 --> compares with ma +/- four std
%    bnd = 5 --> compares with ma +/- five std
%this is a UNILATERAL comparison, the direction should be specified in DIR
%    dir=1 tests if value is ABOVE ma
%    dir=-1 tess if value is BELOW ma

if length(series)<=per, out=NaN(length(series),1);
else
MA=ma(series,per);
SIGMA=mstd(series,per);
if dir==1
     out=double(series>=MA+bnd*SIGMA); 
     out(1:per,1)=0;
else
     out=double(series<=MA-bnd*SIGMA);
     out(1:per,1)=0;
end
end

     