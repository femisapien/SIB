function out=AutJoin(sold,eold,snew,enew,adold,oldb,adnew,varnew,stype,saveoption,moveoption)


% sold='01-Jan-1998';
% eold='11-Apr-2008';
% snew='14-Apr-2008';
% enew='14-Apr-2008';
% saveoption=1;
% moveoption=1;
% stype='Stocks';
% adold='C:/Users/Lorenzo/Documents/MATLAB/database/';
% adnew='C:/Users/Lorenzo/Documents/MATLAB/database/';

load(sprintf('%s%s-START%s-END%s.mat',adold,stype,sold,eold))
disp('database loaded')
varold=BBGDATA;clear BBGDATA e tickers



load(sprintf('%s%s-START%s-END%s.mat',adnew,stype,snew,enew))
disp('incremental data loaded')
varnew=BBGDATA; clear BBGDATA fieldlist

%out=Joindata(fixbase,incbase,inctype)
BBGDATA=JoinData(varold,varnew,1);%include rows
s=sold;
e=enew;

if moveoption==1
movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',stype,sold,eold),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',stype,snew,enew),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
disp('old files archived')
end

clear *old *new
if saveoption==1
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',stype,s,e))
clear
end

disp('Done!')
out='Historical Database: Complete!';