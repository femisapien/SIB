function out=TrueRange(close,high,low)
%computes true range according to J. Welles Wilder
%vectors are supposed to be in column form

out=max(high,lagmatrix(close,1))-min(low,lagmatrix(close,1));