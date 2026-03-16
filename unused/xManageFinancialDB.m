%% SCRIPT: manageFinancialDB.m (v3 - Corrected for mixed dimensions)
%
% This script automates the consolidation and management of Bloomberg data
% files.
%
% PART 1: Consolidates multiple .mat database files into a single,
%         de-duplicated MASTER file.
% PART 2: Re-creates the individual database files by extracting
%         specific ticker lists from the MASTER file.
%
% Requirements: MATLAB R2018b or newer.
%
%==========================================================================

clear; clc;
fprintf('Starting Database Management Script...\n');

%% PART 1: CREATE MASTER FILE
%
% This section merges all individual databases into one MASTER file,
% removing all duplicate securities.
%--------------------------------------------------------------------------
disp('--- Part 1: Creating MASTER file ---');

% 1. Define your 5 source database files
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
    
    % --- FIX 1: Use correct concatenation for each variable ---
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

% --- FIX 2: Index the horizontal BBGDATA (1xN) with the (Mx1) index ---
% We must transpose 'ia' to 'ia'' (1xM) to keep the data horizontal.
uniqueBBGDATA = allBBGDATA(ia');

fprintf('Found %d unique tickers.\n', length(uniqueStockNames));

% Create the struct to save as the MASTER file
MasterFile = otherVariables; % Start with the other variables
MasterFile.StockNames = uniqueStockNames; % (Mx1)
MasterFile.BBGDATA = uniqueBBGDATA;     % (1xM)

% Save the MASTER file
fprintf('Saving new MASTER file: %s\n', masterFileName);
save(masterFileName, '-struct', 'MasterFile', '-v7.3');

toc; % End timer
disp('--- Part 1: MASTER file creation complete ---');


%% PART 2: RE-CREATE INDIVIDUAL DATABASES FROM MASTER
%
% This section uses the new MASTER file and the 'dList' files to
% generate the 5 individual databases.
%--------------------------------------------------------------------------
disp('--- Part 2: Re-creating individual databases ---');

% 1. Define the dList files and their corresponding output names
dListFiles = {
    'dListMACRO2025.mat'
    'dListLEADERS2025.mat'
    'dListSMART2025.mat'
    'dListSTOCKS2025.mat'
    'dListSS2025.mat'
    };

outputDbNames = {
    'MACRO-START01-Jan-2022-END17-Oct-2025.mat'
    'LEADERS-START01-Jan-2022-END17-Oct-2025.mat'
    'SMART-START01-Jan-2022-END17-Oct-2025.mat'
    'STOCKS-START01-Jan-2022-END17-Oct-2025.mat'
    'SS-START01-Jan-2022-END17-Oct-2025.mat'
    };

% 2. Load the MASTER file created in Part 1
fprintf('Loading MASTER file: %s\n', masterFileName);
Master = load(masterFileName);
masterStocks = Master.StockNames; % (Mx1)
masterData = Master.BBGDATA;     % (1xM)

tic; % Start timer

% 3. Loop, extract, and save each new individual database
for i = 1:length(dListFiles)
    listFileName = dListFiles{i};
    outputFileName = outputDbNames{i};
    
    if ~exist(listFileName, 'file')
        warning('dList file not found, skipping: %s', listFileName);
        continue;
    end
    
    fprintf('Processing list: %s\n', listFileName);
    
    % Load the desired list of tickers (assuming they are also Nx1)
    List = load(listFileName);
    if ~isfield(List, 'StockNames')
        warning('dList file %s is missing StockNames. Skipping.', listFileName);
        continue;
    end
    desiredStockNames = List.StockNames;
    
    % Find which tickers from the list are in the MASTER file
    [lia, locb] = ismember(desiredStockNames, masterStocks);
    
    % Get the indices for tickers that were found
    foundIdxInMaster = locb(lia); % (Px1)
    
    % Get the matching stocks (this preserves the order from your dList)
    foundStocks = desiredStockNames(lia); % (Px1)
    
    if length(foundStocks) < length(desiredStockNames)
        fprintf('  Warning: %d tickers from %s were not found in the MASTER file.\n', ...
            length(desiredStockNames) - length(foundStocks), listFileName);
    end
    
    % Create the new struct for saving
    S_new = Master; % Copy all "other" variables (dates, etc.)
    
    % Overwrite with the subset of data
    S_new.StockNames = foundStocks; % (Px1)
    
    % --- FIX 3: Index the 1xM masterData with the Px1 index vector ---
    % Must transpose index to 1xP to create a 1xP output,
    % matching the original file structure.
    S_new.BBGDATA = masterData(foundIdxInMaster'); % (1xP)
    
    % Save the new individual file
    fprintf('  Saving new file: %s\n', outputFileName);
    save(outputFileName, '-struct', 'S_new', '-v7.3');
end

toc; % End timer
disp('--- Part 2: Individual database creation complete ---');
fprintf('All operations finished.\n');