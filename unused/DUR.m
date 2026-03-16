function out=DUR(eold,snew,enew,list)
% Download
% Update
% Run

% out=DUR(eold,snew,enew,list)
listname=sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/StockList%s.mat',list);
updt=EZUpdate2(listname,'C:/Users/Lorenzo/Documents/MATLAB/database/RStocks',snew,enew,1,'dos');
run AutJoinS;
[A_BS,B_WEEKLY,C_RANGE,D_LONG,E_SHORT]=MakeReports('s2',enew,1);


% eold='07-May-2008';
% snew='08-May-2008';
% enew='08-May-2008';

%good split method
%if EQY_SPLIT_DATE = testerday
%then get EQY_SPLIT_ADJUSTMENT_FACTOR
%DIVIDE price fields by it
%record back
%All this BEFORE download

% %example with PEG CN Equity
% temp=BBGDATA{1,4332};
% temp(:,[2 4 5])=temp(:,[2 4 5])./0.16666;
% BBGDATA{1,4332}=temp;
% %or
% BBGDATA{1,4332}(:,[2 4 5])=BBGDATA{1,4332}(:,[2 4 5])./0.16666;


