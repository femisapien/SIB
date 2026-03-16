function [idCurrency]=ConvertCurrency2Id(SerieName,CurrencyString)
% Convert currency name to currency id in the same order as in the Currency
% string vector.
% Input: 
% Serie Name - vector of n string containing in the first 3 position the
% currency ISO code to be decode (non unique entries)
% CurrencyString - vector of string containing the different currency ISO
% code (unique entries)
% Output:
% idCurrency - the numeric vector with currency id (in the same order as in
% the CurrencyString vector
% Example:
% [1, 2, 2, 3]=ConvertCurrency2Id(['EUR'; 'USD'; 'USD'; 'JPY'],['EUR'; 'USD'; 'JPY'])


nSeries=size(SerieName,1)

Curr_tmp=SerieName(:,1:3);

for iProg=1:nSeries
    idCurrency(iProg)=strmatch(Curr_tmp(iProg,1:3), CurrencyString,'exact')
end



