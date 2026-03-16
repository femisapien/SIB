%script to do ONE DAY update both for stocks and other secs
sdate=today;
edate=today;
othersecupdate=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/OtherRevamp.mat','C:/Users/Lorenzo/Documents/MATLAB/database/ROtherSecs',sdate,edate,1,'dos');
stocksupdate=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/database/StockNames04172008.mat','C:/Users/Lorenzo/Documents/MATLAB/database/RStocks',sdate,edate,1,'dos');
exit