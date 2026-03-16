function sdir=xSaveDataDir(pdisk,pdir,ptype,sdate,edate,pnames)
%xSaveDataDir
%function to crreate folder path to save matlab data to common report folder
s0='\';
s1='-';
s3='.mat';
s4='to';

% pdisk='D:\Dropbox\MATLAB\';
% pdir='\database\';
% ptype='RStocks2';
% sdate='01-Jan-2008';
% edate='06-Nov-2015';
% pnames={'-START','-END'};

% pnames=0;
% pdir=0;

if isnumeric(pnames)==1, pnames={'-','-to-'};end

if isstr(pdir)
sdir=strcat(pdisk,pdir,ptype,pnames(1),sdate,pnames(2),edate,s3);
else 
sdir=strcat(pdisk,ptype,pnames(1),sdate,pnames(2),edate,s3);
end


    

