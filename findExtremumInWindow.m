function out = findExtremumInWindow(series, dateVector, windowSize, type)
% findExtremumInWindow Locates a significant price extremum in a sliding window.
%
% SYNTAX:
%   out = findExtremumInWindow(series, dateVector, 20, @min)
%   out = findExtremumInWindow(series, dateVector, 20, @max)
%
% DESCRIPTION:
%   This function analyzes a search period equal to (2 * windowSize). It 
%   identifies the absolute extremum (min/max) within that full period, but 
%   only "reports" it if that extremum occurred within the most recent 
%   half (the "reporting period" of length windowSize).
%
% INPUTS:
%   series      - Numerical vector of prices or values.
%   dateVector  - Vector of MATLAB datenums corresponding to the series.
%   windowSize  - Positive integer defining the recent reporting period.
%   type        - Function handle (@min or @max). Using a handle allows the 
%                 function to execute the underlying algorithm directly 
%                 without the overhead of string parsing or 'feval'.
%
% OUTPUT:
%   out         - A 1x2 vector [dayNumber, excelDate].
%                 dayNumber: 1 = today, 2 = yesterday, etc.
%                 excelDate: The date of occurrence in Excel serial format.
%                 Returns [0, 0] if the extremum is not in the recent window 
%                 or if data is insufficient.
%
% NOTES:
%   - Excel Date Offset: Uses 693960 to convert from MATLAB (0000-01-00) 
%     to Excel (1899-12-30) epochs.
%   - Tie-breaking: Uses 'last' occurrence to favor the most recent data.

% --- Input Validation ---
if nargin < 4
    error('All four inputs (series, dateVector, windowSize, type) are required.');
end

if length(series) ~= length(dateVector)
    error('Input vectors (series and dateVector) must be the same length.');
end

searchPeriodSize = 2 * windowSize;

% Handle short series or empty inputs
if length(series) < searchPeriodSize
    out = [0, 0];
    return;
end

% --- Window Extraction ---
% We look back 2x the windowSize from the end of the provided series
startIndex = length(series) - searchPeriodSize + 1;
searchWindow = series(startIndex:end);
dateWindow = dateVector(startIndex:end);

if all(isnan(searchWindow))
    out = [0, 0];
    return;
end

% --- Execute Extremum Logic ---
% type(searchWindow, [], 'omitnan') executes the passed handle (@min/@max)
extValue = type(searchWindow, [], 'omitnan');

% Find the most recent occurrence if multiple days share the same value
localIndex = find(searchWindow == extValue, 1, 'last');

% --- Logic Gate: Is it in the recent half? ---
% Within the 2*windowSize search, the "recent" half starts after windowSize
if localIndex > windowSize
    reportingIndex = localIndex - windowSize;
    dayNumber = windowSize - reportingIndex + 1;
    
    % MATLAB datenum to Excel serial conversion
    excelDate = dateWindow(localIndex) - 693960;
    out = [dayNumber, excelDate];
else
    % The extremum was "stale" (occurred in the older half of the search)
    out = [0, 0];
end

end