
%from 
inicio='01-jan-2003';
%to 
fim='22-Apr-2008';

%download data
out1=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/Study1.mat','C:/Users/Lorenzo/Documents/MATLAB/database/Study1Stocks',inicio,fim,1,'dos');

%make reports
clear
tic
inicio='01-jan-2003';fim='22-Apr-2008';
[A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('study1',fim,1);
toc=duration1;duration1=duration1/60;
msg=sprintf('Update download took %s minutes',num2str(duration1));
SEG('erica.domingos@gmail.com','Reports for Study 1 done!',msg,[]);
clear

exit