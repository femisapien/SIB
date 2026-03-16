function direction = compareToPast(series, daysAgo)
% compareToPast Compares the latest value with a value from N days ago.
%
% SYNTAX:
%   direction = compareToPast(series, daysAgo)
%
% DESCRIPTION:
%   Compares the current value (end of series) with the value 'daysAgo' past.
%   - Returns 1  if Current > Past
%   - Returns -1 if Current <= Past
%   - Returns 0   if series is too short, empty, or contains NaNs at comparison points.
%
% INPUTS:
%   series  - A numerical vector.
%   daysAgo - A positive integer lookback.
%
% OUTPUT:
%   direction - Integer (1, -1, or 0). 0 is reserved strictly for error/null cases.
%

% --- Input Validation ---
if nargin < 2 || ~isnumeric(daysAgo) || ~isscalar(daysAgo) || daysAgo < 1
    error('daysAgo must be a positive scalar integer.');
end

% --- Error Handling: Insufficient Data ---
% Requires length > daysAgo to ensure the lookback index is valid (>= 1).
if isempty(series) || length(series) <= daysAgo
    direction = 0;
    return;
end

% --- Core Logic ---
currentVal = series(end);
pastVal    = series(end - daysAgo);

% Handle NaNs: Returns 0 if either point is undefined.
if isnan(currentVal) || isnan(pastVal)
    direction = 0;
    return;
end

% Binary output logic:
% 1 for strictly higher, -1 for lower or equal.
if currentVal > pastVal
    direction = 1;
else
    direction = -1;
end

end