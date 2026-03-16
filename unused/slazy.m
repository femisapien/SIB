
% % THE "LAZY" FILE: Used to join and input info for report generator in a % easy and 'lazy' way

%Action Block - Not all three can be zero at the same time
update=1; %get bloomberg data
join=0;   %complete database. Still can be killed below with updq
reports=1;%run complete set of reports

ipath='d:/Users/Lorenzo/Documents/MATLAB/database/';sectype='RStocks2';
listadd='StockList050509.mat';%<<---

sold='01-Jan-2006';
eold='01-Jan-2006';%<<---
snew='01-Jan-2006';%<<---
enew='05-oct-2009';%<<---

updq=1;%to create a new DB from the beginning use only snew and enew
dtype=0;%historical
out=MRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listadd,updq,dtype);clear, clc

% %Action Block
% update=1; %get bloomberg data
% join=0;   %complete database. Still can be killed below with updq
% reports=1;%run complete set of reports
% 
% ipath='D:/Users/Lorenzo/Documents/MATLAB/database/';sectype='ROtherSecs';
% listadd='AC031109.mat';%<<---
% 
% sold='01-Jan-2005';
% eold='01-Jan-2005';%<<---
% snew='01-Jan-2005';%<<---
% enew='05-oct-2009';%<<---
% 
% updq=1;%to create a new DB from the beginning use only snew and enew
% dtype=0;%historical
% out=MRC(update,join,reports,ipath,sectype,sold,eold,snew,enew,listadd,updq,dtype);clear, clc
% 
% 
