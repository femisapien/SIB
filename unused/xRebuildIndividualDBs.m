function xRebuildIndividualDBs(masterFilePath, dListDir, outputDir, endDateInput)
% rebuildIndividualDBs: Re-creates the 5 individual databases from the
% MASTER file using the dList files.
%
% INPUTS:
%   masterFilePath (string): The FULL path to the MASTER.mat file.
%     Example: "C:\101510\database\MASTER-START01-Jan-2022-END17-Oct-2025.mat"
%
%   dListDir (string): The directory where your dList*.mat files are located.
%     Example: "C:\101510\database\Lists"
%
%   outputDir (string): The directory where the new databases will be saved.
%     Example: "C:\101510\database"
%
%   endDateInput (datetime or string):
%     - A datetime object: datetime('today')
%     - A date string: '17-Oct-2025' (format 'dd-mmm-yyyy')
%How to Use the New Function manageMasterDB.m
% You must have the file xRDD.m in your MATLAB path for this to work.
% 
% Example: To ADD/UPDATE tickers (will trigger download):
% masterFile = "C:\101510\database\MASTER-....mat";
% addList = {'NEWTICKER1 US Equity'; 'OLDTICKER1 US Equity'};
% 
% manageMasterDB(masterFile, ...
%                'TickersToAdd', addList, ...
%                'DownloadStartDate', '01-Jan-2022', ...
%                'DownloadEndDate', '17-Oct-2025', ...
%                'DownloadType', 1, ...         % Example value
%                'DownloadSecType', 'Equity'); % Example value
% 			   
% 			   
% Example: To ADD and DELETE at the same time:
% masterFile = "C:\101510\database\MASTER-....mat";
% addList = {'NEWTICKER1 US Equity'};
% deleteList = {'OLDTICKER2 US Equity'};
% 
% manageMasterDB(masterFile, ...
%                'TickersToDelete', deleteList, ...
%                'TickersToAdd', addList, ...
%                'DownloadStartDate', '01-Jan-2022', ...
%                'DownloadEndDate', '17-Oct-2025', ...
%                'DownloadType', 1, ...
%                'DownloadSecType', 'Equity');
% %
%==========================================================================

    fprintf('Starting individual database recreation...\n');

    % --- 1. Validate and Format Input Date ---
    if isstring(endDateInput) || ischar(endDateInput)
        try
            endDate = datetime(endDateInput, 'InputFormat', 'dd-MMM-yyyy');
        catch ME
            fprintf('Error converting input string: %s\n', endDateInput);
            fprintf('Please ensure the format is ''dd-mmm-yyyy'' (e.g., ''17-Oct-2025'').\n');
            rethrow(ME);
        end
    elseif isdatetime(endDateInput) && numel(endDateInput) == 1
        endDate = endDateInput;
    else
        error('Input must be a single datetime object or a date string like ''17-Oct-2025''.');
    end

    endDateStr = datestr(endDate, 'dd-mmm-yyyy');
    fprintf('Using END date: %s\n', endDateStr);
    
    % --- 2. Define File Names and Paths ---
    fprintf('Master file: %s\n', masterFilePath);
    fprintf('dList (Input) Dir: %s\n', dListDir);
    fprintf('Database (Output) Dir: %s\n', outputDir);
    
    startDateStr = 'START01-Jan-2022';

    dListBaseNames = {
        'dListMACRO2025.mat'
        'dListLEADERS2025.mat'
        'dListSMART2025.mat'
        'dListSTOCKS2025.mat'
        'dListSS2025.mat'
        };
    
    listPrefixes = {'MACRO', 'LEADERS', 'SMART', 'STOCKS', 'SS'};
    
    outputDbPaths = cell(length(listPrefixes), 1);
    dListFullPaths = cell(length(dListBaseNames), 1);
    
    for i = 1:length(listPrefixes)
        % Create full path for output files (in the outputDir)
        outputBaseName = sprintf('%s-%s-END%s.mat', ...
                                    listPrefixes{i}, ...
                                    startDateStr, ...
                                    endDateStr);
        outputDbPaths{i} = fullfile(outputDir, outputBaseName);
        
        % Create full path for dList files (in the dListDir)
        dListFullPaths{i} = fullfile(dListDir, dListBaseNames{i});
    end

    % --- 3. Load MASTER File ---
    if ~exist(masterFilePath, 'file')
        error('MASTER file not found: %s.', masterFilePath);
    end
    fprintf('Loading MASTER file...\n');
    Master = load(masterFilePath);
    masterStocks = Master.StockNames; % (Mx1)
    masterData = Master.BBGDATA;     % (1xM)

    tic; % Start timer

    % --- 4. Loop, Extract, and Save Each New Database ---
    for i = 1:length(dListBaseNames)
        listFilePath = dListFullPaths{i};
        outputFilePath = outputDbPaths{i};
        
        if ~exist(listFilePath, 'file')
            warning('dList file not found, skipping: %s', listFilePath);
            continue;
        end
        
        fprintf('Processing list: %s -> %s\n', dListBaseNames{i}, outputFilePath);
        
        List = load(listFilePath);
        if ~isfield(List, 'StockNames')
            warning('dList file %s is missing StockNames. Skipping.', dListBaseNames{i});
            continue;
        end
        desiredStockNames = List.StockNames;
        
        [lia, locb] = ismember(desiredStockNames, masterStocks);
        
        foundIdxInMaster = locb(lia); % (Px1)
        foundStocks = desiredStockNames(lia); % (Px1)
        
        if length(foundStocks) < length(desiredStockNames)
            fprintf('  Warning: %d tickers from %s were not found in the MASTER file.\n', ...
                length(desiredStockNames) - length(foundStocks), dListBaseNames{i});
        end
        
        S_new = Master; 
        S_new.StockNames = foundStocks; 
        S_new.BBGDATA = masterData(foundIdxInMaster'); 
        
        fprintf('  Saving new file: %s\n', outputFilePath);
        save(outputFilePath, '-struct', 'S_new', '-v7.3');
    end

    toc; % End timer
    disp('--- Individual database creation complete ---');
end