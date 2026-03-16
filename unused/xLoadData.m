function out=xLoadData(sold,eold,pdisk,pdir,ptype,pnames)
%xLoadData
%function to load data to make reports
sold='01-Jan-2008';
enew='06-Nov-2015';
pdisk='D:\Dropbox\MATLAB\';
pdir='\database\';
ptype='RStocks2';
pnames={'-START','-END'};

sdir=xSaveDataDir(pdisk,pdir,ptype,sold,enew,pnames);
load(sdir)
disp('Data Loaded.')
out=1;