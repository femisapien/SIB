% function [maIndicatorOutput,gapIndicatorOutput]=CACL_IND(ifile,sectype,upto);
% 
% ipath='database/';
% ipath2=sprintf('%s%s%s.mat',ipath,ifile,upto);
% load(ipath2)
% disp('Data Loaded')
% 
% 
load('SMART-START01-Jan-2024-END16-May-2025.mat')
%%--- CALCULATE INDICATORS ---
% Calculate the 31-day Moving Average indicator
maIndicatorOutput = calculateCustomIndicator(BBGDATA);

% Calculate the Gap Up indicator
gapIndicatorOutput = calculateGapIndicator(BBGDATA);
    
fprintf('All indicator calculations complete.\n');

% --- EXPORT TO SEPARATE EXCEL FILES ---

% Export MA Indicator
outputFileNameMA = 'MA_Indicator_Results.xlsx';
sheetNameMA = 'MA_Indicator';
headerMA = {'31Ma indicator'};
dataForExcelMA = cell(length(maIndicatorOutput) + 1, 1);
dataForExcelMA{1,1} = headerMA{1};
dataForExcelMA(2:end, 1) = num2cell(maIndicatorOutput);

try
    if exist(outputFileNameMA, 'file')
        delete(outputFileNameMA);
        fprintf('Deleted existing file: %s\n', outputFileNameMA);
    end
    xlswrite(outputFileNameMA, dataForExcelMA, sheetNameMA, 'A1');
    fprintf('MA Indicator results successfully exported to %s (Sheet: %s)\n', outputFileNameMA, sheetNameMA);
catch ME_MA
    fprintf('Error exporting MA Indicator to Excel: %s\n', ME_MA.message);
    fprintf('File path: %s\n', fullfile(pwd, outputFileNameMA));
end

% Export Gap Indicator
outputFileNameGap = 'Gap_Indicator_Results.xlsx';
sheetNameGap = 'Gap_Indicator';
headerGap = {'Gap Indicator'};
dataForExcelGap = cell(length(gapIndicatorOutput) + 1, 1);
dataForExcelGap{1,1} = headerGap{1};
dataForExcelGap(2:end, 1) = num2cell(gapIndicatorOutput);

try
    if exist(outputFileNameGap, 'file')
        delete(outputFileNameGap);
        fprintf('Deleted existing file: %s\n', outputFileNameGap);
    end
    xlswrite(outputFileNameGap, dataForExcelGap, sheetNameGap, 'A1');
    fprintf('Gap Indicator results successfully exported to %s (Sheet: %s)\n', outputFileNameGap, sheetNameGap);
catch ME_Gap
    fprintf('Error exporting Gap Indicator to Excel: %s\n', ME_Gap.message);
    fprintf('File path: %s\n', fullfile(pwd, outputFileNameGap));
end

fprintf('Script finished.\n');

%--- INDICATOR CALCULATION FUNCTIONS ---
%These functions are defined below the main script body.
%MATLAB allows functions to be defined in the same file as a script,
%and they will be available to that script.


function indicatorResult = calculateCustomIndicator(BBGDATA)
% Calculates an indicator: 1 if stock spent >2.5 months above 31-day MA, 0 otherwise.
% Args: priceDataCell (1xN cell array, each cell Tx6 matrix [Dates, Close, Vol, High, Low, Open])
    if nargin < 1, error('Input priceDataCell is required.'); end
    if ~iscell(BBGDATA), error('Input priceDataCell must be a cell array.'); end

    numStocks = length(BBGDATA);
    indicatorResult = zeros(numStocks, 1);
    maPeriod = 31;
    consecutiveDaysThreshold = 53; % > 2.5 months (2.5 * 21 trading days = 52.5)

    fprintf('Calculating MA Indicators for %d stocks...\n', numStocks);
    for i = 1:numStocks
        stockData = BBGDATA{1,i};
        if isempty(stockData) || size(stockData,2) < 2 || size(stockData,1) < maPeriod
            indicatorResult(i) = 0; continue;
        end
        prices = stockData(:, 2); % Column 2 is Close Price
        if length(prices) >= maPeriod
            movingAvg = movmean(prices, [maPeriod-1, 0], 'omitnan', 'Endpoints', 'discard');
            validPrices = prices(maPeriod:end);
            minLen = min(length(validPrices), length(movingAvg));
            validPrices = validPrices(1:minLen);
            movingAvg = movingAvg(1:minLen);
        else
            indicatorResult(i) = 0; continue;
        end
        if isempty(validPrices) || isempty(movingAvg)
            indicatorResult(i) = 0; continue;
        end
        priceAboveMA = validPrices > movingAvg;
        consecutiveCount = 0; foundLongPeriod = false;
        for k = 1:length(priceAboveMA)
            if priceAboveMA(k) == 1
                consecutiveCount = consecutiveCount + 1;
            else
                if consecutiveCount > consecutiveDaysThreshold, foundLongPeriod = true; break; end
                consecutiveCount = 0;
            end
        end
        if ~foundLongPeriod && consecutiveCount > consecutiveDaysThreshold, foundLongPeriod = true; end
        indicatorResult(i) = double(foundLongPeriod);
    end
    fprintf('MA Indicator calculation complete.\n');
end

function gapIndicatorResult = calculateGapIndicator(BBGDATA)
% Calculates a gap indicator: 1 if stock opened >= 20% above previous close
% within the last 45 trading days of the series, 0 otherwise.
% Args: priceDataCell (1xN cell array, each cell Tx6 matrix [Dates, Close, Vol, High, Low, Open])
    if nargin < 1, error('Input priceDataCell is required.'); end
    if ~iscell(BBGDATA), error('Input priceDataCell must be a cell array.'); end

    numStocks = length(BBGDATA);
    gapIndicatorResult = zeros(numStocks, 1);
    gapThreshold = 0.20;
    lookbackWindowDays = 45;

    fprintf('Calculating Gap Indicators for %d stocks...\n', numStocks);
    for i = 1:numStocks
        stockData = BBGDATA{1,i};
        if isempty(stockData) || size(stockData,2) < 6
            gapIndicatorResult(i) = 0; continue;
        end
        closePrices = stockData(:, 2);
        openPrices  = stockData(:, 6); % Column 6 is Open Price
        numDataPoints = length(openPrices);
        if numDataPoints < 2
            gapIndicatorResult(i) = 0; continue;
        end
        startDayForCheck = max(2, numDataPoints - lookbackWindowDays + 1);
        stockHadQualifyingGap = false;
        for d = startDayForCheck:numDataPoints
            currentOpen = openPrices(d);
            previousClose = closePrices(d-1);
            if previousClose > 0 
                gap = (currentOpen - previousClose) / previousClose;
                if gap >= gapThreshold
                    stockHadQualifyingGap = true; break;
                end
            end
        end
        gapIndicatorResult(i) = double(stockHadQualifyingGap);
    end
    fprintf('Gap Indicator calculation complete.\n');
end
