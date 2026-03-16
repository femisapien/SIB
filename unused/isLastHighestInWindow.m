function isHighest = isLastHighestInWindow(series, windowSize)
% isLastHighestInWindow Checks if the last element is the maximum in a lookback window.
%
% SYNTAX:
%   isHighest = isLastHighestInWindow(series, windowSize)
%
% DESCRIPTION:
%   This function returns true (logical 1) if the last element of the input 'series'
%   is the maximum value within the final 'windowSize' elements. It is robust and
%   handles series with fewer elements than 'windowSize' without error by
%   adjusting the comparison window to the available data.
%
% INPUTS:
%   series     - A numerical row or column vector.
%   windowSize - A positive integer specifying the lookback window.
%
% OUTPUT:
%   isHighest  - A logical value (true or false). Returns false for an empty series.
%
% EXAMPLE:
%   s = [10, 30, 5, 20];
%   isLastHighestInWindow(s, 4)  % returns false
%   isLastHighestInWindow(s, 2)  % returns true, because 20 > 5
%
% MATLAB Version: R2018b compatible
%

% --- Input Validation ---
% A basic check to ensure the window size is a usable positive integer.
if nargin < 2 || ~isnumeric(windowSize) || ~isscalar(windowSize) || windowSize < 1
    error('windowSize must be a positive scalar integer.');
end

% --- Core Logic ---
% This single, efficient line:
% 1. Short-circuits to false if the series is empty.
% 2. Safely creates the lookback window using 'windowSize'.
% 3. Compares the last element to the max of that dynamically sized window.
isHighest = ~isempty(series) && (series(end) == max(series(max(1, end - windowSize + 1):end)));

end
