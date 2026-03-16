%% SCRIPT: createMasterDB.m
%
% This is a ONE-TIME script to:
% 1. Load all 5 individual database .mat files.
% 2. Concatenate them.
% 3. Identify and remove duplicate tickers.
% 4. Save the consolidated, de-duplicated MASTER file.
%
% Assumes:
%   - StockNames is a (Nx1) vertical cell array.
%   - BBGDATA is a (1xN) horizontal cell array.
%
%==========================================================================

clear; clc;
fprintf('Starting MASTER File Creation...\n');

% 1. Define your 5 SOURCE database files
dbFileNames = {
    'MACRO-START01-Jan-2022-END17-Oct-2025.mat'
    'LEADERS-START01-Jan-2022-END17-Oct-2025.mat'
    'SMART-START01-Jan-2022-END17-Oct-2025.mat'
    'STOCKS-START01-Jan-2022-END17-Oct-2025.mat'
    'SS-START01-Jan-2022-END17-Oct-2025.mat'
    };

masterFileName = 'MASTER-START01-Jan-2022-END17-Oct-2025.mat';

allStockNames = {};
allBBGDATA = {};
otherVariables = struct(); % To store other variables like dates

tic; % Start timer

% Loop through each database file and aggregate its content
for i = 1:length(dbFileNames)
    fileName = dbFileNames{i};
    if ~exist(fileName, 'file')
        warning('File not found, skipping: %s', fileName);
        continue;
    end
    
    fprintf('Loading %s...\n', fileName);
    S = load(fileName);
    
    % Check for required variables
    if ~isfield(S, 'StockNames') || ~isfield(S, 'BBGDATA')
        warning('File %s is missing StockNames or BBGDATA. Skipping.', fileName);
        continue;
    end
    
    % Use correct concatenation for each variable
    allStockNames = [allStockNames; S.StockNames]; % Vertical (Nx1)
    allBBGDATA = [allBBGDATA, S.BBGDATA];     % Horizontal (1xN)
    
    % Store other variables (e.g., startDate, endDate) from the first file
    if i == 1
        vars = fieldnames(S);
        otherVarNames = setdiff(vars, {'StockNames', 'BBGDATA'});
        for k = 1:length(otherVarNames)
            otherVariables.(otherVarNames{k}) = S.(otherVarNames{k});
        end
    end
end

% Now, find all unique stocks and their corresponding data
fprintf('Finding %d total tickers. De-duplicating...\n', length(allStockNames));
[uniqueStockNames, ia] = unique(allStockNames, 'stable');

% Index the horizontal BBGDATA (1xN) with the (Mx1) index vector 'ia'
% We must transpose 'ia' to 'ia'' (1xM) to keep the data horizontal.
uniqueBBGDATA = allBBGDATA(ia');

fprintf('Found %d unique tickers.\n', length(uniqueStockNames));

% Create the struct to save as the MASTER file
MasterFile = otherVariables; % Start with the other variables
MasterFile.StockNames = uniqueStockNames; % (Mx1)