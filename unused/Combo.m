function out=Combo(s,e)


out=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/StockList06042008.mat','C:/Users/Lorenzo/Documents/MATLAB/database/RStocks',s,e,1,'dos');
disp('Global Stock List Updated')
out=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/ss060608.mat','C:/Users/Lorenzo/Documents/MATLAB/database/RSS',s,e,1,'dos');
disp('Restricted Stock List Updated')
out=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/OtherSecs06042008.mat','C:/Users/Lorenzo/Documents/MATLAB/database/ROtherSecs',s,e,1,'dos');
disp('Other Securitites List Updated')

ss=datestr(s-1);
se=datestr(e);

out=AJ('Stocks','01-Jan-2005',ss,se,se);
disp('Global Stocks database ready')
% out=AJ('SS','01-Jan-2005',ss,se,se);
% disp('Restricted Stocks database ready')
% out=AJ('OtherSecs','01-Jan-2005',ss,se,se);
% disp('Other Securitites database ready')


[A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('s2',se,1);
disp('Global Stocks reports ready')
clear
clc
% se=datestr(e);
% [A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('s1','05-Jun-2008',1);
% disp('Restricted Stocks reports ready')
% clear
% clc
% se=datestr(e);
% [A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('o','05-Jun-2008',1);
% disp('Other Securitites reports ready')
