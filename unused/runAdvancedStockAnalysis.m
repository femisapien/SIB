function runAdvancedStockAnalysis(data_path, refname, fstr1, sold, fstr2, enew, index_loc, ma_configurations)
% runAdvancedStockAnalysis calculates various stock indicators and exports them.
%
% Args:
%   data_path (char): Path to the database folder (e.g., 'C:\101510\database\').
%   refname (char): Reference name for the file (e.g., 'MACRO').
%   fstr1, sold, fstr2, enew (char): Parts for filename construction.
%   index_loc (double): Column index in BBGDATA for the market index (1-based).
%   ma_configurations (struct array): Array of structs with fields:
%                                     .MA_type ('S' or 'E')
%                                     .ma_window (integer)
%                                     .ma_periodicity ('D', 'W', 'M')

    fprintf('--- Starting Advanced Stock Analysis ---\n');
    fprintf('Parameters:\n');
    fprintf('  Data Path: %s\n', data_path);
    fprintf('  Refname: %s, StartDate: %s, EndDate: %s\n', refname, sold, enew);
    fprintf('  Index Location in BBGDATA: %d\n', index_loc);
    fprintf('  Number of MA Configurations: %d\n', length(ma_configurations));

    % --- 1. Construct File Paths ---
    input_filename_stem = sprintf('%s%s%s%s%s', refname, fstr1, sold, fstr2, enew);
    full_input_mat_path = fullfile(data_path, [input_filename_stem, '.mat']);

    output_filename_stem = sprintf('%s%s%s%s%s%s', 'ranking', refname, fstr1, sold, fstr2, enew);
    full_output_mat_path = fullfile(data_path, [output_filename_stem, '.mat']);
    
    excel_export_base_folder = 'C:\101510\';
    if ~exist(excel_export_base_folder, 'dir')
        fprintf('Creating Excel export directory: %s\n', excel_export_base_folder);
        try mkdir(excel_export_base_folder); 
        catch ME_mkdir
            fprintf('FATAL ERROR: Could not create directory %s: %s\n', excel_export_base_folder, ME_mkdir.message);
            fprintf('Please create the directory manually and try again.\n');
            return; 
        end
    end
    full_output_excel_path = fullfile(excel_export_base_folder, [output_filename_stem, '.xlsx']);

    fprintf('Input MAT file: %s\n', full_input_mat_path);
    fprintf('Output MAT file: %s\n', full_output_mat_path);
    fprintf('Output Excel file: %s\n', full_output_excel_path);

    % --- 2. Load Data ---
    fprintf('Attempting to load data from: %s\n', full_input_mat_path);
    if ~exist(full_input_mat_path, 'file')
        fprintf('FATAL ERROR: Input MAT file not found at: %s\n', full_input_mat_path);
        return;
    end

    try
        loaded_data_struct = load(full_input_mat_path);
        fprintf('File loaded. Inspecting contents of loaded_data_struct:\n');
        disp(loaded_data_struct);
        fprintf('Fields found: %s\n', strjoin(fieldnames(loaded_data_struct), ', '));
    catch ME_load
        fprintf('FATAL ERROR loading MAT file %s: %s\n', full_input_mat_path, ME_load.message);
        return;
    end

    if ~isfield(loaded_data_struct, 'BBGDATA')
        fprintf('FATAL ERROR: Field "BBGDATA" NOT found in the loaded MAT file struct.\n');
        fprintf('Available fields were: %s\n', strjoin(fieldnames(loaded_data_struct), ', '));
        return;
    end
    if ~isfield(loaded_data_struct, 'StockNames')
        fprintf('FATAL ERROR: Field "StockNames" NOT found in the loaded MAT file struct.\n');
        fprintf('Available fields were: %s\n', strjoin(fieldnames(loaded_data_struct), ', '));
        return;
    end
    
    BBGDATA = loaded_data_struct.BBGDATA;
    StockNames_loaded = loaded_data_struct.StockNames; 
    
    if ~iscell(BBGDATA) || isempty(BBGDATA)
        fprintf('FATAL ERROR: BBGDATA is not a valid cell array or is empty.\n'); return;
    end
    if ~iscell(StockNames_loaded) || isempty(StockNames_loaded)
        fprintf('FATAL ERROR: StockNames is not a valid cell array or is empty.\n'); return;
    end
    if length(BBGDATA) ~= length(StockNames_loaded)
        fprintf('FATAL ERROR: Length of BBGDATA (%d) and StockNames (%d) do not match.\n', length(BBGDATA), length(StockNames_loaded)); return;
    end

    num_total_entities = length(BBGDATA);
    fprintf('Data loaded successfully. Number of entities (stocks+index): %d\n', num_total_entities);

    % --- Initialize results storage ---
    results = struct();
    desired_excel_headers = {}; 

    results.StockNames = StockNames_loaded(:); 
    desired_excel_headers{end+1} = 'StockNames';

    % --- 3. RSI-based Indicators ---
    fprintf('Calculating RSI-based indicators...\n');
    if index_loc < 1 || index_loc > num_total_entities
        fprintf('FATAL ERROR: index_loc %d is out of bounds for BBGDATA size %d.\n', index_loc, num_total_entities); return;
    end
    index_daily_data_raw = BBGDATA{index_loc};
    if isempty(index_daily_data_raw)
        fprintf('FATAL ERROR: Index data at index_loc %d is empty.\n', index_loc); return;
    end
    
    try
        index_dates_dt = datetime(index_daily_data_raw(:,1), 'ConvertFrom', 'datenum');
        index_close_prices = index_daily_data_raw(:,2);
        index_tt_daily = array2timetable(index_close_prices, 'RowTimes', index_dates_dt, 'VariableNames', {'ClosePrice'});
    catch ME_index_tt
        fprintf('FATAL ERROR: Could not create timetable for index data: %s\n', ME_index_tt.message); return;
    end
    
    rsi_period_14d = 14;
    rsi14_index_series_tt = calculateRSI(index_tt_daily, rsi_period_14d, 'ClosePrice');
    latest_rsi14_index = NaN;
    if ~isempty(rsi14_index_series_tt) && height(rsi14_index_series_tt) > 0 && ismember('RSI', rsi14_index_series_tt.Properties.VariableNames)
        valid_rsi_idx = find(~isnan(rsi14_index_series_tt.RSI), 1, 'last');
        if ~isempty(valid_rsi_idx), latest_rsi14_index = rsi14_index_series_tt.RSI(valid_rsi_idx); end
    end

    rsi_5_weeks_values = nan(num_total_entities, 1);
    diff_rsi_strings = cell(num_total_entities, 1);
    rsi_5w_ind_values = nan(num_total_entities, 1); % Use NaN for insufficient/error

    for i = 1:num_total_entities
        current_entity_data_raw = BBGDATA{i};
        if isempty(current_entity_data_raw) || size(current_entity_data_raw,1) < 2 || size(current_entity_data_raw,2) < 2 % Min data for dates/prices
            diff_rsi_strings{i} = 'NoData'; rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN;
            continue;
        end
        
        try
            entity_dates_dt = datetime(current_entity_data_raw(:,1), 'ConvertFrom', 'datenum');
            entity_close_prices = current_entity_data_raw(:,2);
            entity_tt_daily = array2timetable(entity_close_prices, 'RowTimes', entity_dates_dt, 'VariableNames', {'ClosePrice'});
        catch ME_entity_tt
            fprintf('Warning: Could not create timetable for entity %s: %s. Skipping RSI.\n', StockNames_loaded{i}, ME_entity_tt.message);
            diff_rsi_strings{i} = 'TTError'; rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN;
            continue;
        end

        latest_rsi14_stock = NaN;
        if height(entity_tt_daily) >= rsi_period_14d
            rsi14_stock_series_tt = calculateRSI(entity_tt_daily, rsi_period_14d, 'ClosePrice');
            if ~isempty(rsi14_stock_series_tt) && height(rsi14_stock_series_tt) > 0 && ismember('RSI', rsi14_stock_series_tt.Properties.VariableNames)
                valid_rsi_idx = find(~isnan(rsi14_stock_series_tt.RSI), 1, 'last');
                if ~isempty(valid_rsi_idx), latest_rsi14_stock = rsi14_stock_series_tt.RSI(valid_rsi_idx); end
            end
        end
        
        if ~isnan(latest_rsi14_stock) && ~isnan(latest_rsi14_index)
            diff_val = latest_rsi14_stock - latest_rsi14_index;
            if diff_val > 10, diff_rsi_strings{i} = 'POSITIVE'; else, diff_rsi_strings{i} = 'NEGATIVE'; end
        else, diff_rsi_strings{i} = 'NoDiffData'; end % More specific than NoData

        rsi_period_5w = 5; 
        min_daily_points_for_5w_rsi = (rsi_period_5w + rsi_period_5w -1) * 5; % approx (5 weeks for data, 5 weeks for RSI window) * 5 days/week
        if height(entity_tt_daily) >= min_daily_points_for_5w_rsi
            try
                entity_tt_weekly = resampleTimeseriesToPeriodicity(entity_tt_daily, 'W', 'ClosePrice');
                if ~isempty(entity_tt_weekly) && height(entity_tt_weekly) >= rsi_period_5w
                    rsi5w_stock_series_tt = calculateRSI(entity_tt_weekly, rsi_period_5w, 'ClosePrice'); 
                    latest_rsi5w_stock = NaN;
                     if ~isempty(rsi5w_stock_series_tt) && height(rsi5w_stock_series_tt) > 0 && ismember('RSI', rsi5w_stock_series_tt.Properties.VariableNames)
                        valid_rsi_idx = find(~isnan(rsi5w_stock_series_tt.RSI), 1, 'last');
                        if ~isempty(valid_rsi_idx), latest_rsi5w_stock = rsi5w_stock_series_tt.RSI(valid_rsi_idx); end
                    end
                    if ~isnan(latest_rsi5w_stock)
                        rsi_5_weeks_values(i) = latest_rsi5w_stock;
                        if latest_rsi5w_stock > 90, rsi_5w_ind_values(i) = -1; else, rsi_5w_ind_values(i) = 0; end
                    else, rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN; end % NaN if RSI calc failed
                else, rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN; end % NaN if not enough weekly data
            catch ME_retime_rsi
                fprintf('Warning: Could not process weekly RSI for %s: %s\n', StockNames_loaded{i}, ME_retime_rsi.message);
                rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN;
            end
        else, rsi_5_weeks_values(i) = NaN; rsi_5w_ind_values(i) = NaN; end % NaN if not enough daily data
    end
    
    results.RSI_5_WEEKS = rsi_5_weeks_values; 
    desired_excel_headers{end+1} = 'RSI_5_WEEKS';
    results.Diff_RSI = diff_rsi_strings; 
    desired_excel_headers{end+1} = 'Diff_RSI';
    results.RSI_5W_ind = rsi_5w_ind_values; 
    desired_excel_headers{end+1} = 'RSI_5W_ind';
    fprintf('RSI-based indicators calculated.\n');

    % --- 4. MA-based Indicators ---
    for c = 1:length(ma_configurations)
        config = ma_configurations(c);
        fprintf('Calculating MA-based indicators for config: Type=%s, Window=%d, Periodicity=%s\n', ...
            config.MA_type, config.ma_window, config.ma_periodicity);
        
        % Pass StockNames_loaded for debug messages inside the helper function
        [dir_MA_col, dir_MA_Ratio_col, signal_col] = calculateMA_And_Ratio_Indicators(BBGDATA, index_loc, ...
            config.MA_type, config.ma_window, config.ma_periodicity, StockNames_loaded); 
        
        ma_name_part = sprintf('%sMA%d%s', config.MA_type, config.ma_window, config.ma_periodicity);
        
        original_col_name_dir_ma = ['Direction_of_' ma_name_part];
        valid_field_name_dir_ma = matlab.lang.makeValidName(original_col_name_dir_ma);
        results.(valid_field_name_dir_ma) = dir_MA_col;
        desired_excel_headers{end+1} = original_col_name_dir_ma;

        original_col_name_dir_ma_ratio = ['Direction_of_' ma_name_part 'VSINDEX']; 
        valid_field_name_dir_ma_ratio = matlab.lang.makeValidName(original_col_name_dir_ma_ratio);
        results.(valid_field_name_dir_ma_ratio) = dir_MA_Ratio_col;
        desired_excel_headers{end+1} = original_col_name_dir_ma_ratio;

        original_col_name_signal = sprintf('MA%d%s%sSignal', config.ma_window, config.ma_periodicity, config.MA_type);
        valid_field_name_signal = matlab.lang.makeValidName(original_col_name_signal); 
        results.(valid_field_name_signal) = signal_col;
        desired_excel_headers{end+1} = original_col_name_signal; 
    end
    fprintf('MA-based indicators calculated.\n');

    % --- 5. Save to .mat file ---
    fprintf('Saving all results to MAT file: %s\n', full_output_mat_path);
    try
        OutputStruct = struct();
        OutputStruct.StockNames = results.StockNames;
        OutputStruct.RSI_5_WEEKS = results.RSI_5_WEEKS; 
        OutputStruct.Diff_RSI = results.Diff_RSI;       
        OutputStruct.RSI_5W_ind = results.RSI_5W_ind;   
        
        current_results_fields = fieldnames(results);
        for k=1:length(current_results_fields)
            fieldName = current_results_fields{k};
            if ~(strcmp(fieldName, 'StockNames') || strcmp(fieldName, 'RSI_5_WEEKS') || ...
                 strcmp(fieldName, 'Diff_RSI') || strcmp(fieldName, 'RSI_5W_ind'))
                OutputStruct.(fieldName) = results.(fieldName); 
            end
        end
        save(full_output_mat_path, '-struct', 'OutputStruct');
        fprintf('MAT file saved successfully.\n');
    catch ME_save, fprintf('Error saving output MAT file: %s\n', ME_save.message); end

    % --- 6. Export to Excel ---
    fprintf('Exporting results to Excel file: %s\n', full_output_excel_path);
    try
        T_results = struct2table(results);
        
        if width(T_results) == length(desired_excel_headers)
            T_results.Properties.VariableNames = desired_excel_headers;
        else
            fprintf('Warning: Column count mismatch for Excel headers (%d table_cols vs %d desired_headers).\n', ...
                    width(T_results), length(desired_excel_headers));
            fprintf('Table Variable Names used by struct2table: %s\n', strjoin(T_results.Properties.VariableNames,', '));
            fprintf('Desired Excel Headers collected: %s\n', strjoin(desired_excel_headers',', ')); % Transpose for easier reading
            fprintf('Using default (struct field) names for Excel export due to mismatch.\n');
        end

        if exist(full_output_excel_path, 'file'), delete(full_output_excel_path); end
        writetable(T_results, full_output_excel_path, 'Sheet', 'Indicators', 'WriteVariableNames', true);
        fprintf('Excel file exported successfully.\n');
    catch ME_excel, fprintf('Error exporting to Excel: %s (%s)\n', ME_excel.message, ME_excel.identifier); end
    
    fprintf('--- Advanced Stock Analysis Finished ---\n');
end

% ====== Helper Functions ======

function rsi_tt_out = calculateRSI(input_tt, period, price_col_name)
    rsi_tt_out = timetable; 
    if isempty(input_tt) || height(input_tt) < period 
        %fprintf('DebugRSI: Input timetable empty or too short for RSI period %d.\n', period);
        if ~isempty(input_tt)
             rsi_values_nan = nan(height(input_tt),1);
             try rsi_tt_out = addvars(input_tt(:,{}), rsi_values_nan, 'NewVariableNames', 'RSI'); catch; end
        end
        return;
    end
    
    actual_price_col_name = '';
    if ismember(price_col_name, input_tt.Properties.VariableNames)
         actual_price_col_name = price_col_name;
    elseif ismember('ClosePrice', input_tt.Properties.VariableNames)
         actual_price_col_name = 'ClosePrice';
    elseif ismember('Close', input_tt.Properties.VariableNames)
         actual_price_col_name = 'Close';
    else
        fprintf('Warning: Price column for RSI (tried %s, ClosePrice, Close) not found in timetable.\n', price_col_name);
        rsi_values_nan = nan(height(input_tt),1);
        try rsi_tt_out = addvars(input_tt(:,{}), rsi_values_nan, 'NewVariableNames', 'RSI'); catch; end
        return; 
    end

    prices = input_tt.(actual_price_col_name);
    rsi_values = nan(size(prices)); 
    
    try
        first_valid_idx = find(~isnan(prices), 1, 'first');
        last_valid_idx = find(~isnan(prices), 1, 'last');
        if isempty(first_valid_idx) || (last_valid_idx - first_valid_idx + 1) < period
             %fprintf('Warning: Not enough non-NaN data points in price series for RSI period %d.\n', period);
        else
            % rsindex should handle NaNs by returning NaNs for those periods
            rsi_values = rsindex(prices, period); 
        end
        rsi_tt_out = addvars(input_tt(:,{}), rsi_values, 'NewVariableNames', 'RSI');
    catch ME_rsi
        fprintf('Warning: rsindex failed for period %d: %s. RSI values will be NaN. Ensure Financial Toolbox.\n', period, ME_rsi.message);
        rsi_values_nan_on_error = nan(height(input_tt),1);
        try rsi_tt_out = addvars(input_tt(:,{}), rsi_values_nan_on_error, 'NewVariableNames', 'RSI'); catch; end
    end
end

function [resampled_tt] = resampleTimeseriesToPeriodicity(daily_tt, periodicity_char, price_col_name)
    resampled_tt = timetable; 
    if isempty(daily_tt), return; end
    
    actual_price_col_name = '';
    if ismember(price_col_name, daily_tt.Properties.VariableNames)
         actual_price_col_name = price_col_name;
    elseif ismember('ClosePrice', daily_tt.Properties.VariableNames)
         actual_price_col_name = 'ClosePrice';
    elseif ismember('Close', daily_tt.Properties.VariableNames)
         actual_price_col_name = 'Close';
    else
        fprintf('Warning: Price column for resampling (tried %s, ClosePrice, Close) not found.\n', price_col_name);
        return;
    end
    
    tt_to_retime = daily_tt(:, {actual_price_col_name}); 
    
    try
        switch upper(periodicity_char)
            case 'W', resampled_tt = retime(tt_to_retime, 'weekly', 'lastvalue');
            case 'M', resampled_tt = retime(tt_to_retime, 'monthly', 'lastvalue');
            case 'D', resampled_tt = tt_to_retime; 
            otherwise
                fprintf('Warning: Unknown periodicity %s. Returning daily.\n', periodicity_char);
                resampled_tt = tt_to_retime;
        end
        if ~isempty(resampled_tt) && ismember(actual_price_col_name, resampled_tt.Properties.VariableNames)
             resampled_tt.Properties.VariableNames{actual_price_col_name} = 'ClosePrice'; 
        end
    catch ME_retime
        fprintf('Warning: Could not resample data for periodicity %s: %s\n', periodicity_char, ME_retime.message);
    end
end

function ma_series = calculateMA(price_series_vector, window, type)
    ma_series = NaN(size(price_series_vector)); 
    if isempty(price_series_vector) || length(price_series_vector) < window, return; end
    
    first_valid_idx = find(~isnan(price_series_vector), 1, 'first');
    last_valid_idx = find(~isnan(price_series_vector), 1, 'last');
    if isempty(first_valid_idx) || (last_valid_idx - first_valid_idx + 1) < window
        return;
    end

    type = upper(type);
    try
        if strcmp(type, 'S')
            % movmean with 'fill' for Endpoints will ensure output is same size as input
            % and leading elements that cannot form a full window will be NaN (if omitnan is true)
            % or filled based on 'fill' option. Using 'omitnan' and then relying on it padding.
            ma_series = movmean(price_series_vector, [window-1, 0], 'omitnan');
        elseif strcmp(type, 'E')
            ma_series = movavg(price_series_vector, 'e', window); % Financial Toolbox
        else, fprintf('Warning: Unknown MA type %s.\n', type); end
    catch ME_ma
        fprintf('Warning: MA calculation failed (type %s, window %d): %s. Ensure Financial Toolbox for EMA.\n', type, window, ME_ma.message);
    end
end

function direction_str = getLatestDirection(series_vector)
    direction_str = 'FLAT'; 
    series_vector_clean = series_vector(~isnan(series_vector)); 
    if length(series_vector_clean) < 2, return; end 
    
    diff_val = series_vector_clean(end) - series_vector_clean(end-1);
    epsilon = 1e-9; 
    if diff_val > epsilon, direction_str = 'UP';
    elseif diff_val < -epsilon, direction_str = 'DOWN';
    else, direction_str = 'FLAT'; end
end

function [all_dir_MA_stock, all_dir_MA_ratio, all_signals] = calculateMA_And_Ratio_Indicators(BBGDATA, index_loc, MA_type, ma_window, ma_periodicity_char, StockNames_loaded_for_debug)
    num_entities = length(BBGDATA);
    all_dir_MA_stock = cell(num_entities, 1);
    all_dir_MA_ratio = cell(num_entities, 1);
    all_signals = cell(num_entities, 1);

    all_dir_MA_stock(:) = {'NoDataInit'}; all_dir_MA_ratio(:) = {'NoDataInit'}; all_signals(:) = {'NoDataInit'};

    index_data_raw = BBGDATA{index_loc};
    if isempty(index_data_raw)
        fprintf('Warning: Index data is empty for MA config %s%d%s.\n', MA_type, ma_window, ma_periodicity_char);
        all_dir_MA_stock(:) = {'NoIndexData'}; all_dir_MA_ratio(:) = {'NoIndexData'}; all_signals(:) = {'NoIndexData'};
        return; 
    end
    
    try
        index_dates_dt = datetime(index_data_raw(:,1), 'ConvertFrom', 'datenum');
        index_tt_daily = array2timetable(index_data_raw(:,2), 'RowTimes', index_dates_dt, 'VariableNames', {'ClosePrice'});
    catch ME_idx_tt_create
        fprintf('Warning: Failed to create timetable for index for MA config %s%d%s: %s\n',MA_type, ma_window, ma_periodicity_char, ME_idx_tt_create.message);
        all_dir_MA_stock(:) = {'IndexTTError'}; all_dir_MA_ratio(:) = {'IndexTTError'}; all_signals(:) = {'IndexTTError'};
        return;
    end

    index_tt_resampled = resampleTimeseriesToPeriodicity(index_tt_daily, ma_periodicity_char, 'ClosePrice');
    if isempty(index_tt_resampled) || height(index_tt_resampled) < ma_window
        fprintf('Warning: Not enough resampled index data for MA %s%d%s.\n',MA_type, ma_window, ma_periodicity_char); 
        all_dir_MA_stock(:) = {'InsuffIndexDataResampled'}; all_dir_MA_ratio(:) = {'InsuffIndexDataResampled'}; all_signals(:) = {'InsuffIndexDataResampled'};
        return;
    end
    
    ma_series_index_vector = calculateMA(index_tt_resampled.ClosePrice, ma_window, MA_type);
    index_tt_ma = addvars(index_tt_resampled, ma_series_index_vector, 'NewVariableNames', {'MA_val'});
    if isempty(index_tt_ma) % MA calculation could have failed and returned empty
         fprintf('Warning: Index MA calculation failed for MA %s%d%s.\n',MA_type, ma_window, ma_periodicity_char);
         all_dir_MA_stock(:) = {'IndexMACalcError'}; all_dir_MA_ratio(:) = {'IndexMACalcError'}; all_signals(:) = {'IndexMACalcError'};
        return;
    end
    index_tt_ma.Properties.VariableNames{'ClosePrice'} = 'IndexPrice_Resampled';
    index_tt_ma.Properties.VariableNames{'MA_val'} = 'IndexMA';


    for s = 1:num_entities
        stock_name_debug = StockNames_loaded_for_debug{s};
        current_entity_data_raw = BBGDATA{s};
        if isempty(current_entity_data_raw) || size(current_entity_data_raw,1) < 2 || size(current_entity_data_raw,2) < 2
            all_dir_MA_stock{s} = 'InsuffStockData'; all_dir_MA_ratio{s} = 'InsuffStockData'; all_signals{s} = 'InsuffStockData';
            continue; 
        end

        try
            entity_dates_dt = datetime(current_entity_data_raw(:,1), 'ConvertFrom', 'datenum');
            entity_tt_daily = array2timetable(current_entity_data_raw(:,2), 'RowTimes', entity_dates_dt, 'VariableNames', {'ClosePrice'});
        catch ME_stock_tt_create
            fprintf('Warning: Failed to create timetable for stock %s for MA config %s%d%s: %s\n', stock_name_debug, MA_type, ma_window, ma_periodicity_char, ME_stock_tt_create.message);
            all_dir_MA_stock{s} = 'StockTTError'; all_dir_MA_ratio{s} = 'StockTTError'; all_signals{s} = 'StockTTError';
            continue;
        end
        
        entity_tt_resampled = resampleTimeseriesToPeriodicity(entity_tt_daily, ma_periodicity_char, 'ClosePrice');
        if isempty(entity_tt_resampled) || height(entity_tt_resampled) < ma_window
            all_dir_MA_stock{s} = 'InsuffStockDataResampled'; all_dir_MA_ratio{s} = 'InsuffStockDataResampled'; all_signals{s} = 'InsuffStockDataResampled';
            continue; 
        end

        ma_series_stock_vector = calculateMA(entity_tt_resampled.ClosePrice, ma_window, MA_type);
        entity_tt_ma = addvars(entity_tt_resampled, ma_series_stock_vector, 'NewVariableNames', {'MA_val'});
         if isempty(entity_tt_ma) % MA calculation could have failed
            all_dir_MA_stock{s} = 'StockMACalcError'; all_dir_MA_ratio{s} = 'StockMACalcError'; all_signals{s} = 'StockMACalcError';
            continue;
        end
        entity_tt_ma.Properties.VariableNames{'ClosePrice'} = 'StockPrice_Resampled';
        entity_tt_ma.Properties.VariableNames{'MA_val'} = 'StockMA';
        
        if s == index_loc
            all_dir_MA_stock{s} = getLatestDirection(index_tt_ma.IndexMA);
            all_dir_MA_ratio{s} = 'N/A_IndexItself';
            all_signals{s} = 'N/A_IndexItself';
            continue;
        end

        try
            synced_tt = synchronize(entity_tt_ma, index_tt_ma, 'intersection'); 
            synced_tt = rmmissing(synced_tt); 
        catch ME_sync
             fprintf('Warning: Sync failed for entity %s (%d) for MA config %s%d%s: %s.\n', ...
                 stock_name_debug, s, MA_type, ma_window, ma_periodicity_char, ME_sync.message);
             all_dir_MA_stock{s} = 'SyncError'; all_dir_MA_ratio{s} = 'SyncError'; all_signals{s} = 'SyncError';
             continue;
        end
        
        if height(synced_tt) < 2
            all_dir_MA_stock{s} = 'NoDataPostSync'; all_dir_MA_ratio{s} = 'NoDataPostSync'; all_signals{s} = 'NoDataPostSync';
            continue; 
        end

        all_dir_MA_stock{s} = getLatestDirection(synced_tt.StockMA);
        
        % Ensure IndexMA is not zero before division for ma_ratio
        temp_index_ma = synced_tt.IndexMA;
        temp_index_ma(abs(temp_index_ma) < 1e-9) = NaN; % Replace zero/small with NaN to avoid Inf
        ma_ratio_series = synced_tt.StockMA ./ temp_index_ma;
        ma_ratio_series(isinf(ma_ratio_series) | isnan(ma_ratio_series)) = NaN; 
        all_dir_MA_ratio{s} = getLatestDirection(ma_ratio_series);
        
        % Ensure IndexPrice_Resampled is not zero for px_ratio
        temp_index_price = synced_tt.IndexPrice_Resampled;
        temp_index_price(abs(temp_index_price) < 1e-9) = NaN;
        px_ratio_series = synced_tt.StockPrice_Resampled ./ temp_index_price;
        px_ratio_series(isinf(px_ratio_series) | isnan(px_ratio_series)) = NaN;
        
        valid_comp_idx = ~isnan(px_ratio_series) & ~isnan(ma_ratio_series);
        comp_px_ratio = px_ratio_series(valid_comp_idx);
        comp_ma_ratio = ma_ratio_series(valid_comp_idx);

        if length(comp_px_ratio) < 1
            all_signals{s} = 'NoCompDataSignal';
        else
            px_r_t = comp_px_ratio(end);
            ma_r_t = comp_ma_ratio(end);
            if length(comp_px_ratio) >= 2 
                px_r_t_minus_1 = comp_px_ratio(end-1);
                ma_r_t_minus_1 = comp_ma_ratio(end-1);
                
                epsilon_ratio = 1e-9; % Epsilon for ratio comparisons
                is_below_prev = px_r_t_minus_1 <= ma_r_t_minus_1 + epsilon_ratio;
                is_above_now = px_r_t > ma_r_t + epsilon_ratio;
                is_above_prev = px_r_t_minus_1 >= ma_r_t_minus_1 - epsilon_ratio;
                is_below_now = px_r_t < ma_r_t - epsilon_ratio;

                crossed_up = is_below_prev && is_above_now; 
                crossed_down = is_above_prev && is_below_now;

                if crossed_up, all_signals{s} = 'BUY';
                elseif crossed_down, all_signals{s} = 'SELL';
                else 
                    if px_r_t > ma_r_t, all_signals{s} = 'POSITIVE'; else, all_signals{s} = 'NEGATIVE'; end
                end
            else 
                 if px_r_t > ma_r_t, all_signals{s} = 'POSITIVE'; else, all_signals{s} = 'NEGATIVE'; end
            end
        end
    end
end