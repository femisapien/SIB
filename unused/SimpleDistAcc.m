function [out,varargout]=SimpleDistAcc(type,last,volume,window)
%calculates 'original' disribution and/or accumulation days, defined as a
%trading day in whih both absolute return anv volume are higher than the
%ones in previous day (return negative - distribution, return positive -
%accumulation). Calculates also the sum of each measure in a given window,
%if called as [acc,Sacc]=SimpleDistAcc(type,last,volume,window), for
%example.

%INPUTS:
%type:
%   -1: distribution
%    1: accumulation
%    0: both
%last: closing prices of security (series)
%volume: traded volume of security (series)
%window: number of points to accumulate (scalar)



dl=sign(Returns(last,1,2));
dld=dl;dld(dld~=-1,1)=0;
dla=dl;dla(dla~=1,1)=0;
dv=sign(Returns(volume,1,2));
dv(dv~=1,1)=0;

acc=dv.*dla;
dist=dv.*dld;
Sacc=msum(acc,window);
Sdist=abs(msum(dist,window));

if type==1,
    out=acc;
    varargout={Sacc};
elseif type == -1
    out=dist;
    varargout={Sdist};
elseif type==0
    out=[acc dist];
    varargout={[Sacc Sdist]};
else error('Invalid Type')
end



