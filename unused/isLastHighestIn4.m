function isHighest = isLastHighestIn4(series)
% isLastHighestIn4 Checks if the last element is the maximum of the last four.
%
% SYNTAX:
%   isHighest = isLastHighestIn4(series)
%
% DESCRIPTION:
%   This function returns true (logical 1) if the last element of the input 'series'
%   is the maximum value within its final four elements. It is robust and
%   handles series with fewer than four elements without error by adjusting
%   the comparison window.
%
% INPUTS:
%   series - A numerical row or column vector.
%
% OUTPUT:
%   isHighest - A logical value (true or false). Returns false for an empty series.
%
% EXAMPLE:
%   isLastHighestIn4([10, 2, 5, 20])  % returns true
%   isLastHighestIn4([10, 30, 5, 20]) % returns false
%   isLastHighestIn4([50, 60])        % returns true, handles short series
%
% MATLAB Version: R2018b compatible
%

% The core logic is a single, efficient line that:
% 1. Short-circuits to false if the series is empty.
% 2. Safely creates the lookback window (max(1, end-3):end).
% 3. Compares the last element to the max of that window.
isHighest = ~isempty(series) && (series(end) == max(series(max(1, end-3):end)));

end
