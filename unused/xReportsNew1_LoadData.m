% % new get data function
% cd('I:\101510\functions');
% 
% 
% if update==1,
%     rdir=strcat(d,'\',sectype,'\lists',listadd);
%     load(rdir);
%     sdate=snew;
%     edate=enew;
%     fields={'PX_LAST','PX_VOLUME','PX_HIGH','PX_LOW','PX_OPEN'};
%     period={'daily','calendar'};
%     
% if join==1,
%     
%     BBGDATAi=xEZUpdate(StockNames,sdate,edate,fields,period);
%     clear fileds period
%     
%     dbig=strcat(d,'\',sectype,'-START',sold,'-END',eold,'.mat');
%     load(dbig);
%     BBGDATAt=BBGDATA;
%     clear BBGDATA
%     
%     dsmall=strcat(d,'\',sectype,'-START',enew,'-END',snew,'.mat');
% %     load(dsmall);
%     
%     BBGDATA=xEZJoin(BBGDATAt,BBGDATAi);
%     
%     clear BBGDATAi 
%     dsave=strcat(d,'\',sectype,'-START',sold,'-END',enew,'.mat');
%     save(dsave);
%     
%     
%     
%     