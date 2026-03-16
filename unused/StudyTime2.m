inicio='01-jan-2003';fim='22-Apr-2008';

out2=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/Study2.mat','C:/Users/Lorenzo/Documents/MATLAB/database/Study2Stocks',inicio,fim,1,'dos');
tic
inicio='01-jan-2003';fim='22-Apr-2008';
[A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('study2',fim,1);
toc=duration2;duration2=duration2/60;
msg=sprintf('Update download took %s minutes',num2str(duration2));
SEG('erica.domingos@gmail.com','Reports for Study 2 done!',msg,[]);
clear
exit

