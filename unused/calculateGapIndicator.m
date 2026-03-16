function gapIndicatorResult = calculateGapIndicator(priceDataCell)
% Calculates a gap indicator: 1 if the stock opened >= 20% above the
% previous close within the last 45 trading days of the series, 0 otherwise.
%
% Args:
%   priceDataCell: A 1xN cell array where each cell contains a Tx6 matrix
%                  [Dates, Close, Volume, High, Low, Open] for a stock.
%
% Returns:
%   gapIndicatorResult: An Nx1 double array with the indicator (1 or 0) for each stock.

    if nargin < 1
        error('Input priceDataCell is required.');
    end
    if ~iscell(priceDataCell)
        error('Input priceDataCell must be a cell array.');
    end

    numStocks = length(priceDataCell);
    gapIndicatorResult = zeros(numStocks, 1); % Initialize output array with zeros

    % --- Configuration ---
    gapThreshold = 0.20;    % 20% gap
    lookbackWindowDays = 45; % Last 45 trading days

    fprintf('Calculating Gap Indicators for %d stocks...\n', numStocks);

    for i = 1:numStocks
        %fprintf('Processing Gap Indicator for stock %d of %d...\n', i, numStocks); % Can be verbose

        stockData = priceDataCell{i};

        if isempty(stockData) || size(stockData, 2) < 6 % Need Open and Close
            fprintf('  Stock %d (Gap): Insufficient columns. Skipping.\n', i);
            gapIndicatorResult(i) = 0;
            continue;
        end

        closePrices = stockData(:, 2);
        openPrices  = stockData(:, 6);
        numDataPoints = length(openPrices);

        if numDataPoints < 2
            % Not enough data to calculate a gap from a previous close
            %fprintf('  Stock %d (Gap): Less than 2 data points. Skipping.\n', i);
            gapIndicatorResult(i) = 0;
            continue;
        end

        % Define the window to check for gaps: the last 'lookbackWindowDays'
        % The loop for checking gaps will go from day 2 to numDataPoints.
        % We are interested if any such gap occurred within the segment of data
        % representing the last 'lookbackWindowDays' of the *available series*.

        % Start checking for gaps from the second day of the relevant window
        % The actual days we examine are from (numDataPoints - lookbackWindowDays + 1) to numDataPoints.
        % The gaps occur *on* these days, relative to the day before.
        
        startDayForCheck = max(2, numDataPoints - lookbackWindowDays + 1);
        
        stockHadQualifyingGap = false; % Flag for the current stock

        for d = startDayForCheck:numDataPoints
            currentOpen = openPrices(d);
            previousClose = closePrices(d-1);

            if previousClose > 0 % Avoid division by zero or issues with zero/negative prices
                gap = (currentOpen - previousClose) / previousClose;
                if gap >= gapThreshold
                    stockHadQualifyingGap = true;
                    break; % Found a qualifying gap in the window for this stock
                end
            end
        end

        if stockHadQualifyingGap
            gapIndicatorResult(i) = 1;
        else
            gapIndicatorResult(i) = 0;
        end
    end
    fprintf('Gap Indicator calculation complete.\n');
end