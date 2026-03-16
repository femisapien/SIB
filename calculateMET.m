function finalIndicator = calculateMET(BBGDATA, extWindow, trendDays)
% CALCULATEMET Market Extremum Trend Indicator
%
% SYNTAX:
%   indicator = calculateMET(BBGDATA, 4, 30)
%
% DESCRIPTION:
%   Calculates a trend-exhaustion indicator based on the relative timing 
%   of recent price extremums (Highs/Lows) combined with a long-term 
%   price momentum trend.
%
%   The indicator returns 1 (Bullish) when a recent price low follows a 
%   high during a downward trend, and -1 (Bearish) when a recent price 
%   high follows a low during an upward trend.
%
% INPUTS:
%   BBGDATA   - 1xN cell array where each cell contains a market data matrix:
%               Col 1: Date (MATLAB datenum format)
%               Col 2: Close Price
%               Col 4: High Price
%               Col 5: Low Price
%
%   extWindow - Integer. The number of days used to define the "recent" 
%               reporting period (e.g., 4 days). The function searches 
%               a total of (2 * extWindow) to find the extremum.
%
%   trendDays - Integer. The number of trading days to look back for the 
%               price momentum comparison (e.g., 30 days).
%
% OUTPUT:
%   finalIndicator - [Nx1] double vector of signals:
%                    1  : [Close < Close(trendDays ago)] AND [Date of Low > Date of High]
%                   -1  : [Close > Close(trendDays ago)] AND [Date of High > Date of Low]
%                    0  : Conditions not met, "stale" extremums, or missing data.
%
% DEPENDENCIES:
%   - findExtremumInWindow.m
%   - compareToPast.m
%
% NOTES:
%   - Date Comparison: Logic relies on the fact that newer dates have 
%     higher integer values (Date_Low > Date_High means Low is more recent).
%   - Data Sufficiency: Automatically skips cells that are empty or 
%     have fewer rows than the required trendDays lookback.

numAssets = size(BBGDATA, 2);
finalIndicator = zeros(numAssets, 1);

for i = 1:numAssets
    try
        assetData = BBGDATA{1,i};
        
        % Check for empty data or insufficient history
        if isempty(assetData) || size(assetData, 1) <= trendDays
            continue; 
        end
        
        dates     = assetData(:, 1);
        closePx   = assetData(:, 2);
        highPx    = assetData(:, 4);
        lowPx     = assetData(:, 5);
        
        % 1. Find the Extremums [dayNumber, excelDate]
        % Uses function handles @max/@min for performance.
        resHigh = findExtremumInWindow(highPx, dates, extWindow, @max);
        resLow  = findExtremumInWindow(lowPx, dates, extWindow, @min);
        
        % 2. Calculate the Trend Signal
        % compareToPast returns 1 (Higher) or -1 (Lower/Equal)
        priceTrend = compareToPast(closePx, trendDays);
        
        % 3. Extract Serial Dates (Index 2 of the output vector)
        dateOfHigh = resHigh(2);
        dateOfLow  = resLow(2);
        
        % 4. Determine Final Signal
        % We check > 0 to ensure the high/low was significant and not "stale"
        if (priceTrend == -1) && (dateOfLow > dateOfHigh) && (dateOfHigh > 0)
            finalIndicator(i) = 1;
            
        elseif (priceTrend == 1) && (dateOfHigh > dateOfLow) && (dateOfLow > 0)
            finalIndicator(i) = -1;
            
        else
            finalIndicator(i) = 0;
        end
        
    catch
        % Assign 0 for failed assets to maintain vector alignment
        finalIndicator(i) = 0;
    end
end

end