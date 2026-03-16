%script to update data on commodities, stock indexes and currencies, daily, after market closes.
GetBloombergData(today,today,'dis',1,'C:\Users\Lorenzo\Documents\MATLAB\excel\OtherSecuritiesNames.xls',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'},'OtherSecs');

%OtherSecuritiesNames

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

%SEND EMAIL FOR MYSELF
%sendmail('recipients','subject','message','attachments') 
sendmail('erica.domingos@gmail.com',sprintf('Update for %s-%s done!',datestr(today),'Other Securities'),'Other Securities')
exit