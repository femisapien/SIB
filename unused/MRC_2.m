function out=MRC2(update,join,reports,ipath,sectype,sold,eold,snew,enew,listadd,updq,dtype)
%update, join and reports are binaries to choose which parts will be executed
%BASE
% ipath='C:/Users/Lorenzo/Documents/MATLAB/database/';
% sectype='RStocks';
% sold='01-Jan-2005';
% eold='14-Jul-2008';
% snew='15-Jul-2008';
% enew='15-Jul-2008';
% listadd='brlist071508.mat';
% updq=1;
% dtype=0 for traditional historical download from Blommberg or
% dtype=1 for 'GETDATA' download (similar to BDP in Excel)


%SECOND LEVEL
ifile=sprintf('-START%s-END',sold);
ifile='-START01-Jan-2007-END';
ifile=strcat(sectype,ifile);
upto=enew;
if isempty(strfind(sectype,'Stocks'))~=1,fix=1;else fix=0;end
seclistpath=strcat(ipath,'lists/');
seclistpath=strcat(seclistpath,listadd);
savepath=strcat(ipath,sectype);
s=snew;
e=enew;

%check

%update
if update==1
datatype='dos';
emailys=0;
if dtype==0,
out=EZUpdate2(seclistpath,savepath,s,e,emailys,datatype);
disp('Historical Update')
else
out=HybridUpdate(enew,sectype,sold,eold);
%out=EZUpdate5(seclistpath,savepath,s,e,emailys,datatype);     
disp('Current day Update')
end
disp('Bloomberg Update: Done!')
else
     disp('UPDATE not selected')
end


% % join
if join==1
if updq==1
%sectype='RStocks';
out=AJ(sectype,sold,eold,snew,enew,fix);
disp('Database Update: Done!')
else
disp('No Database Update Required')
end
else
     disp('JOIN not selected')
end


% run reps
if reports==1
savequestion=1;
ThinLine=MakeReportsThin12i2L3_2(ifile,sectype,upto,savequestion);
disp('Reports: Done!')
else
     disp('REPORTS not selected')
end



out='Done!'
