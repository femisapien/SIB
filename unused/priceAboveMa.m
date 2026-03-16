function indicatorResult = priceAboveMa(priceDataCell)
% Calculates an indicator: 1 if stock spent >2.5 months above 31-day MA, 0 otherwise.
%
% Args:
%   priceDataCell: A 1xN cell array where each cell contains a Tx6 matrix
%                  [Dates, Close, Volume, High, Low, Open] for a stock.
%                  This function specifically uses column 2 (Close prices).
%
% Returns:
%   indicatorResult: An Nx1 double array with the indicator (1 or 0) for each stock.

    if nargin < 1
        error('Input priceDataCell is required.');
    end
    if ~iscell(priceDataCell)
        error('Input priceDataCell must be a cell array.');
    end

    numStocks = length(priceDataCell);
    indicatorResult = zeros(numStocks, 1);

    maPeriod = 31;
    consecutiveDaysThreshold = 53; 

    fprintf('Calculating MA Indicators for %d stocks...\n', numStocks);

    for i = 1:numStocks
        %fprintf('Processing MA Indicator for stock %d of %d...\n', i, numStocks);

        stockData = priceDataCell{i};

        if isempty(stockData) || size(stockData, 2) < 2 || size(stockData,1) < maPeriod
            fprintf('  Stock %d (MA): Insufficient data/columns. Skipping.\n', i);
            indicatorResult(i) = 0;
            continue;
        end

        prices = stockData(:, 2); % Column 2 is Close Price

        if length(prices) >= maPeriod
            movingAvg = movmean(prices, [maPeriod-1, 0], 'omitnan', 'Endpoints', 'discard');
            validPrices = prices(maPeriod:end);
            
            minLen = min(length(validPrices), length(movingAvg));
            validPrices = validPrices(1:minLen);
            movingAvg = movingAvg(1:minLen);
        else
            indicatorResult(i) = 0;
            continue;
        end

        if isempty(validPrices) || isempty(movingAvg)
            indicatorResult(i) = 0;
            continue;
        end

        priceAboveMA = validPrices > movingAvg;
        consecutiveCount = 0;
        foundLongPeriod = false;

        for k = 1:length(priceAboveMA)
            if priceAboveMA(k) == 1
                consecutiveCount = consecutiveCount + 1;
            else
                if consecutiveCount > consecutiveDaysThreshold
                    foundLongPeriod = true;
                    break; 
                end
                consecutiveCount = 0;
            end
        end
        if ~foundLongPeriod && consecutiveCount > consecutiveDaysThreshold
            foundLongPeriod = true;
        end

        indicatorResult(i) = double(foundLongPeriod); % Convert logical to double
    end
    fprintf('MA Indicator calculation complete.\n');
end