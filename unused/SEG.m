
function out=SEG(rec,tit,msg,att)

% rec='erica.domingos@gmail.com';
% tit=sprintf('Update for %s-%s done!',datestr(today),'Stocks');
% msg='Test';
% att=[];

%SEND EMAIL SETUP
% Define these variables appropriately:
mail ='columbusnots@gmail.com'; %Your GMail email address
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
sendmail(rec,tit,msg,att)
out=1