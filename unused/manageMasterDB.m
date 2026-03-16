function manageMasterDB(masterFilePath, varargin)
% manageMasterDB: Adds, updates, and/or deletes tickers in the MASTER file.
%
% This function now INTEGRATES the download logic.
% - If 'TickersToAdd' is provided, it calls 'xRDD' to fetch the data.
% - 'DataForAdd' is no longer a parameter.
% - 'TickersToDelete' works as before.
%
% INPUTS:
%   masterFilePath (string): Full path to the MASTER.mat file.
%
% PARAMETER-VALUE PAIRS:
%
%   'TickersToAdd' (cell array, Nx1): A vertical cell array of tickers to
%     add or update.
%
%   'TickersToDelete' (cell array, Nx1): A vertical cell array of tickers
%     to delete.
%
%   --- DOWNLOAD PARAMETERS (Required if 'TickersToAdd' is used) ---
%
%   'DownloadStartDate' (string/datetime): Start date for xRDD.
%   'DownloadEndDate' (string/datetime): End date for xRDD.
%   'DownloadType' (any): 'type' argument for xRDD.
%   'DownloadSecType' (any): 'sectype' argument for xRDD.
%
%   --- (Optional) DOWNLOAD PARAMETERS ---
%
%   'DownloadFields' (cell): 'fields' argument for xRDD.
%     (Default: {'PX_LAST','PX_VOLUME','PX_HIGH','PX_LOW','PX_OPEN'})
%
%   'DownloadPeriod' (cell): 'period' argument for xRDD.
%     (Default: {'daily','calendar'})
%
%================================G==========================================

    % --- 1. Setup Input Parser for flexible arguments ---
    p = inputParser;
    
    checkFilePath = @(x) (isstring(x) || ischar(x)) && ~isempty(x);
    checkColCell = @(x) iscell(x) && (iscolumn(x) || isempty(x));
    checkDate = @(x) (isstring(x) || ischar(x) || isdatetime(x)) && ~isempty(x);
    
    addRequired(p, 'masterFilePath', checkFilePath);
    addParameter(p, 'TickersToAdd', {}, checkColCell);
    addParameter(p, 'TickersToDelete', {}, checkColCell);
    
    % Download parameters
    addParameter(p, 'DownloadStartDate', '');
    addParameter(p, 'DownloadEndDate', '');
    addParameter(p, 'DownloadType', '');
    addParameter(p, 'DownloadSecType', '');
    addParameter(p, 'DownloadFields', {'PX_LAST','PX_VOLUME','PX_HIGH','PX_LOW','PX_OPEN'});
    addParameter(p, 'DownloadPeriod', {'daily','calendar'});

    try
        parse(p, masterFilePath, varargin{:});
    catch ME
        fprintf('Error parsing input arguments.\n');
        rethrow(ME);
    end

    % --- 2. Get Validated Inputs ---
    masterFilePath = p.Results.masterFilePath;
    tickersToAdd = p.Results.TickersToAdd;
    tickersToDelete = p.Results.TickersToDelete;
    
    % Get download inputs
    sdate = p.Results.DownloadStartDate;
    edate = p.Results.DownloadEndDate;
    type = p.Results.DownloadType;
    sectype = p.Results.DownloadSecType;
    fields = p.Results.DownloadFields;
    period = p.Results.DownloadPeriod;
    
    % This will be populated by the download
    dataForAdd = {}; 

    if ~exist(masterFilePath, 'file')
        error('Master file not found at: %s', masterFilePath);
    end
    
    if isempty(tickersToAdd) && isempty(tickersToDelete)
        fprintf('No tickers provided for addition or deletion. No changes made.\n');
        return;
    end
    
    % --- 3. Resolve Overlaps (Delete Wins) ---
    if ~isempty(tickersToAdd) && ~isempty(tickersToDelete)
        [overlappingTickers, ia] = intersect(tickersToAdd, tickersToDelete);
        
        if ~isempty(overlappingTickers)
            fprintf('Warning: %d tickers were on both add and delete lists. They will be DELETED.\n', length(overlappingTickers));
            tickersToAdd(ia) = []; % Remove them from the "add" operation
        end
    end

    % --- 4. Process Deletions (Full I/O Pass) ---
    if ~isempty(tickersToDelete)
        fprintf('Starting BATCH DELETE operation...\n');
        
        fprintf('Loading MASTER file (this may take a moment)...\n');
        Master = load(masterFilePath);
        
        isListedForDeletion = ismember(Master.StockNames, tickersToDelete);
        numToDelete = sum(isListedForDeletion);
        
        if numToDelete == 0
            fprintf('No tickers from the delete list were found in the MASTER file.\n');
        else
            fprintf('Found %d of %d tickers to delete.\n', numToDelete, length(tickersToDelete));
            Master.StockNames(isListedForDeletion) = []; % (Nx1)
            Master.BBGDATA(isListedForDeletion) = [];    % (1xN)
            
            fprintf('Re-saving MASTER file...\n');
            save(masterFilePath, '-struct', 'Master', '-v7.3');
            fprintf('Batch delete complete. %d tickers removed.\n', numToDelete);
        end
    end

    % --- 5. Process Add/Updates (Download + Partial I/O Pass) ---
    if ~isempty(tickersToAdd)
        fprintf('Starting BATCH ADD/UPDATE operation...\n');
        
        % --- 5a. Validate Download Parameters ---
        if isempty(sdate) || isempty(edate) || isempty(type) || isempty(sectype)
            error('To add tickers, you MUST provide ''DownloadStartDate'', ''DownloadEndDate'', ''DownloadType'', and ''DownloadSecType''.');
        end
        
        % --- 5b. Call Your xRDD Downloader ---
        fprintf('Downloading data for %d tickers from %s to %s...\n', ...
                length(tickersToAdd), datestr(sdate), datestr(edate));
        try
            % This calls your function xRDD.m
            % We assume 'out' is a 1xN horizontal cell array, matching BBGDATA.
            out = xRDD(sdate, edate, fields, period, tickersToAdd, type, sectype);
            dataForAdd = out;
            
            if length(dataForAdd) ~= length(tickersToAdd)
                warning('xRDD output length (%d) does not match ticker list length (%d). Check xRDD.', ...
                        length(dataForAdd), length(tickersToAdd));
            end
            fprintf('Download complete.\n');
            
        catch ME
            fprintf('!!! ERROR during xRDD data download !!!\n');
            fprintf('The function xRDD failed. No tickers were added or updated.\n');
            rethrow(ME);
        end

        % --- 5c. Write to File (using matfile) ---
        fprintf('Using matfile for efficient write...\n');
        m = matfile(masterFilePath, 'Writable', true);
        
        masterStockNames = m.StockNames;
        [isUpdate, locInMaster] = ismember(tickersToAdd, masterStockNames);
        
        % Handle Updates
        updateIndicesInList = find(isUpdate);
        numUpdates = length(updateIndicesInList);
        if numUpdates > 0
            fprintf('Found %d existing tickers to update.\n', numUpdates);
            masterIndicesToUpdate = locInMaster(updateIndicesInList);
            dataForUpdate = dataForAdd(updateIndicesInList);
            
            m.BBGDATA(1, masterIndicesToUpdate) = dataForUpdate;
            fprintf('Successfully updated %d tickers.\n', numUpdates);
        else
            fprintf('No existing tickers found. No updates performed.\n');
        end

        % Handle New Additions
        newIndicesInList = find(~isUpdate);
        numNew = length(newIndicesInList);
        if numNew > 0
            fprintf('Found %d new tickers to add.\n', numNew);
            tickersToAdd_new = tickersToAdd(newIndicesInList);
            dataToAdd_new = dataForAdd(newIndicesInList);
            
            m.StockNames(end+1:end+numNew, 1) = tickersToAdd_new;
            m.BBGDATA(1, end+1:end+numNew) = dataToAdd_new;
            fprintf('Successfully added %d new tickers.\n', numNew);
        else
            fprintf('No new tickers found. No additions performed.\n');
        end
        
        fprintf('Batch add/update complete.\n');
    end
    
    fprintf('--- Master file management complete. ---\n');
end