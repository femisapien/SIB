Excel = actxserver('Excel.Application');
Excel.Visible=1;

% %% UPDATE AC REPORT FILE
AW = Excel.Workbooks.Open('D:\Dropbox\101510\test\A_work.xlsm');
% AC = Excel.Workbooks.Open('I:\101510\AC151130.xlsm');
% Excel.ExecuteExcel4Macro('!UpdMatlabData()');
% Excel.ExecuteExcel4Macro('!UpdBlpData()');
% 
% AC.Save;
% AC.Close;

% %% UPDATE AC CALC FILE
% NO = Excel.Workbooks.Open('D:\Dropbox\101510\test\NO_work.xlsm');
% rtoday='I:\101510\AC151202';
% rwago='I:\101510\AC151125';
% Sheets = Excel.ActiveWorkBook.Sheets;
% CONTROL = get(Sheets, 'Item', 1);
% invoke(CONTROL, 'Activate');
% Activesheet = Excel.Activesheet;
% ActivesheetRange = get(Activesheet,'Range','C2');
% set(ActivesheetRange, 'Value', rtoday);
% ActivesheetRange = get(Activesheet,'Range','C3');
% set(ActivesheetRange, 'Value', rwago);
% Excel.ExecuteExcel4Macro('!LoadData()');
% NO.Save;
% NO.Close;
% 
% %% REFRESH AC CALC FILE
% NO = Excel.Workbooks.Open('D:\Dropbox\101510\test\NO_work.xlsm');
% Excel.ExecuteExcel4Macro('!RefreshTables()');
% NO.Save;
% NO.Close;

%% UPDATE SR REPORT FILE
rtoday ='I:\101510\SR151201';
ryest = 'I:\101510\SR151130';
rwago = 'I:\101510\SR151124';
% SR = Excel.Workbooks.Open('I:\101510\SR151130.xlsm');
% Excel.ExecuteExcel4Macro('!UMD()');
% Excel.ExecuteExcel4Macro('!UBD()');



%% REFRESH SR CALC FILE
NS = Excel.Workbooks.Open('D:\Dropbox\101510\test\NS_work.xlsm');
Sheets = Excel.ActiveWorkBook.Sheets;
CONTROL = get(Sheets, 'Item', 2);
invoke(CONTROL, 'Activate');
Activesheet = Excel.Activesheet;
ActivesheetRange = get(Activesheet,'Range','C3');
set(ActivesheetRange, 'Value', rtoday);
ActivesheetRange = get(Activesheet,'Range','C4');
set(ActivesheetRange, 'Value', ryest);
ActivesheetRange = get(Activesheet,'Range','C5');
set(ActivesheetRange, 'Value', rwago);
Excel.ExecuteExcel4Macro('!Openworkbooks()');


NS = Excel.Workbooks.Open('D:\Dropbox\101510\test\NS_work.xlsm');
Sheets = Excel.ActiveWorkBook.Sheets;
CONTROL = get(Sheets, 'Item', 2);
invoke(CONTROL, 'Activate');
Activesheet = Excel.Activesheet;
Excel.ExecuteExcel4Macro('!UpdatePivotTables()');
NS.Save;


delete(Excel);