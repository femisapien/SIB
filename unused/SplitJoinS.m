clear, clc


%sectype='OtherSecs';
%s='01-Jan-1994';

sectype='Stocks';
s='01-Jan-1996';
e='31-Mar-2008';




load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Split%s-START%s-END%s.mat',sectype,s,e))
disp('new data for split stocks loaded')

assignin('base','dsplit',BBGDATA);
assignin('base','splittickers',tickers);
clear BBGDATA  tickers filename

load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e))
disp('database loaded')

assignin('base','dold',BBGDATA);
clear BBGDATA fieldlist
loc=xlsread('C:\Users\Lorenzo\Documents\MATLAB\excel\SplitStockNumbers.xls');loc(:,2)=[];
%b=dold;

for i=1:size(loc,1)
     tloc=loc(i);dold{1,tloc}=dsplit{1,i};
     clear tloc
end
clear i

BBGDATA=dold;

movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/Split%s-START%s-END%s.mat',sectype,s,e),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
disp('old files archived')

clear dold dsplit
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,s,e))
clear
disp('Done!')

