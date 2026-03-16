% Define MA configurations to test
ma_configs = [];
ma_configs(1).MA_type = 'S'; ma_configs(1).ma_window = 50; ma_configs(1).ma_periodicity = 'D';
ma_configs(2).MA_type = 'S'; ma_configs(2).ma_window = 65; ma_configs(2).ma_periodicity = 'D';
ma_configs(3).MA_type = 'S'; ma_configs(3).ma_window = 39; ma_configs(3).ma_periodicity = 'W';
ma_configs(3).MA_type = 'E'; ma_configs(3).ma_window = 100; ma_configs(3).ma_periodicity = 'D';
% Add more configurations as needed

% --- Define parameters for the main function call ---
db_path = 'C:\101510\database\'; 
idx_loc = 1; % Example: Assuming the first entry in BBGDATA is the index

% Example for one file set
ref = 'SMART';
f1  = '-START';
sdate = '01-Jan-2024'; % Adjust to your actual file name date format
f2  = '-END';
edate = '16-May-2025'; % Adjust to your actual file name date format

runAdvancedStockAnalysis(db_path, ref, f1, sdate, f2, edate, idx_loc, ma_configs);