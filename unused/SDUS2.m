%script to update data on commodities, stock indexes and currencies, daily, after market closes.
load StockNames

GetBloombergData(today-4,today-1,'dis',0,stocklist,{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'},'Stocks');
%GetBloombergData(today,today,'dis',1,'C:/Users/Lorenzo/Documents/MATLAB/excel/StockNames.xls',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'},'Stocks');

%OtherSecuritiesNames


% [sproblem,msg,msg2,t,t2]=VerifyTicker('Stock');
% xlswrite(sprintf('Problems-%s.xls',datestr(today)),sproblem,'Problems');
% xlswrite(sprintf('Problems-%s.xls',datestr(today)),t,'Old');
% xlswrite(sprintf('Problems-%s.xls',datestr(today)),t2,'New');
% save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Problems-%s-Stocks.mat',e));
% [splitf,tickersf]=VerifySplit(sectype,today-5,today);
% xlswrite(sprintf('Problems-%s.xls',datestr(today)),tickersf,'Split','A1');
% xlswrite(sprintf('Problems-%s.xls',datestr(today)),splitf,'Split','B1');

%SEND EMAIL SETUP
% Define these variables appropriately:
mail = 'matlab.notifications@gmail.com'; %Your GMail email address
password = 'matlab2008'; %Your gmail password
% Then this code will set up the preferences properly:
setpref('Internet','E_mail',mail);
setpref('Internet','SMTP_Server','smtp.gmail.com');
setpref('Internet','SMTP_Username',mail);
setpref('Internet','SMTP_Password',password);
props = java.lang.System.getProperties;
props.setProperty('mail.smtp.auth','true');
props.setProperty('mail.smtp.socketFactory.class', 'javax.net.ssl.SSLSocketFactory');
props.setProperty('mail.smtp.socketFactory.port','465');
% 
% %SEND EMAIL FOR MYSELF
% %sendmail('recipients','subject','message','attachments') 
% sendmail('erica.domingos@gmail.com',sprintf('Ticker Verification for %s-%s done!',datestr(today),'Stocks'),{msg;msg2},...
%      {sprintf('Problems-%s.xls',datestr(today));sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Problems-%s-Stocks.mat',e)});
% 

%SEND EMAIL FOR MYSELF
%sendmail('recipients','subject','message','attachments') 
sendmail('erica.domingos@gmail.com',sprintf('Update for %s-%s done!',datestr(today-1),'Stocks'),' Stocks')
exit