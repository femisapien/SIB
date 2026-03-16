function out=MA3CIReport(DAILY,lookback)

% c=bloomberg;
% 
% for i=1:size(StockNames,1)
% DAILY{1,i}=fetch(c,StockNames{i,1}, 'HISTORY', 'PX_LAST', '01-jan-2000', '10-dec-2010','dos');
% disp(i)
% end,clear i c


for i=1:size(DAILY,2)
    signal=MA3CI(DAILY{1,i}(:,2),5,20,65,2,10);
    %signal=MA3CI(DAILY{1,i}(:,2),30,81,179,2,10);
    SIG{i,1}=signal;
    resp(i,1)=max(signal(end-lookback+1:end));
    resp(i,2)=min(signal(end-lookback+1:end));
    clear signal
    %disp(i)
end
clear i x

out=resp;