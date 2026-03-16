function out=xRDJ_Data(update,pjoin,sold,eold,snew,enew,fields,period,pdisk,pdir,ptype,pnames)
%xRDJ_Data
%function to download and/or update existing database with bloomberg data and make reports

sold='01-Jan-2008';
eold='05-Nov-2015';
snew='06-Nov-2015';
enew='06-Nov-2015';
fields={'PX_LAST','PX_VOLUME','PX_HIGH','PX_LOW','PX_OPEN'};
period={'daily','calendar'};
pdisk='D:\Dropbox\MATLAB\';
pdir='\database\';
ptype='RStocks2';
pnames={'-START','-END'};

if update==1
    BBGDATAi=xEZUpdate(StockNames,snew,enew,fields,period);
    sdir=xSaveDataDir(pdisk,pdir,ptype,snew,enew,pnames);
    save(sdir);
    clear sdir
elseif update==0,
    BBGDATA=xEZUpdate(StockNames,sold,enew,fields,period);
    sdir=xSaveDataDir(pdisk,pdir,ptype,sold,enew,pnames);
    save(sdir);
    clear sdir
else
    disp('ERROR: Invalid option.')
end
    
    
if pjoin==1
    sdir_t=xSaveDataDir(pdisk,pdir,ptype,sold,eold,pnames);
    sdir_i=xSaveDataDir(pdisk,pdir,ptype,snew,enew,pnames);
    load(sdir_t);
    BBGDATAt=BBGDATA;
    clear BBGDATA
    load(sdir_i);
    clear sdir_*
    
    BBGDATA=xEZJoin(BBGDATAt,BBGDATAi);
    clear BBGDATAi BBGDATAt
    sdir=xSaveDataDir(pdisk,pdir,ptype,sold,enew,pnames);
    save(sdir);
    clear sdir
    
elseif pjoin==0
    disp('JOIN not selected.')
else
    disp('ERROR: Invalid option.')
end

disp('Finished Data Update.')
out=1;
    
    
    