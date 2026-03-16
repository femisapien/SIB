function out1=RunDailyReports(sectype,listadd,update,join,reports,eold,snew,enew)
%Run Sibilla's technical reports for a given list of securities. Can be
%used for any list but currently it's tailored for the ones used internally
%
%
%INPUTS:
% sectype: text. type of securities to name the files. Currently used are
%          'RStocks2' and 'ROtherSecs'.
% listadd: text. list of tickers for which data will be downloaded.
%  update: binary. 1 for bloomberg update, 0 just to run the reports.
%    join: binary. 1 to consoldade current day data with existing database,
%          0 for no consolidation.
% reports: binary. 1 to run reports. 0 just to download data.
%    eold: 'dd-mmm-yyyy'. date of last available data.
%    snew: 'dd-mmm-yyyy'. start date for data download.
%    enew: 'dd-mmm-yyyy'. end date for data download.
%OUTPUT:
% file sectype-Reports-for-enew.mat

addpath('G:\101510\functions')
cd('G:\101510\')

if update==0&&join==0&&reports==0,error('Nothing to do.'),end

% ipath='database\';
% 
% sold='01-Jan-2007';
% 
% updq=1;%to create a new DB from the beginning use only snew and enew
% dtype=0;%historical

out=MRC(update,join,reports,'database\',sectype,sold,eold,snew,enew,listadd,1,0);
%fdel=strcat(strcat(strcat(strcat(sectype,'-START'),sold),'-END'),eold);
% delete database/fdel

clear dtype eold fdel ipath join listadd out reports  snew sold update updq
clc

% d='G:\101510\database';
out=WriteOut('G:\101510\database',sectype,enew);

out1=strcat('Finished Reports for ',sectype);
end