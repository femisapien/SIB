function [stocks] = GETSTOCKS(varargin)
%   Retrieve stock price data over time from Internet information
%   provider; calculate return and volatility information; plot.
%   Returns structure variable with data, dates and summary statistics. 
%   Interactive chart created for first listed company.
%
%   a = getstocks(startdate, enddate, periodicity, {3 stock symbols});
%   
%   stock symbols are optional; default symbols are listed below.
%
% Examples:  a = getstocks('Jan 1 1998', 'may 15 2003', 'd')
%       "fetches" stock prices for GM,  Dow Jones Industrials, and Nasdaq
%       Composite; which GetStocks then analyzes. A second example is:
%                namelist = {'SBC', 'DCX', 'ORCL'}
%                b = getstocks('Jan 1 1998', 'may 15 2003', 'd', namelist)
%        This fetches, and analyzes, data on three other companies.
%   
%   Requires:   (1) Active internet connection.
%                       (2) Data provider service, such as Yahoo, Bloomberg, IDC; These
%                   data providers may change service, parameters, etc.
%                   without notice. Their services are not part of the
%                   toolbox.  
%                       (3) Matlab datafeed toolbox, financial toolbox, 
%                   (and, optionally, FTS toolbox).
%                   Disclaimer: Confirm data and analysis before making investment
%                   decisions; this program is not investment advice.
%
%   (c) 2003, 2004, 2005 Anderson Economic Group LLC
%   Part of Business Economics Toolbox; for use by license only.
%   Reference: Business Economics and Finance, by Patrick L. Anderson
%      CRC Press, 2004. http://www.crcpress.com. 
%   Basic theory: Mean-variance framework of Markovitz and Sharpe.
%      See W.F. Sharpe, Macro-Investment Analsyis, http://www.stanford.edu/~wfsharpe/mia/mia.htm


%   PLA 16 May 2003; 6 June 03; 23 Aug 2004; 5 Mar 2005
%   last revision: corrected Nasdaq symbol; edited figure commands;
%               improved portfolio statistics; allowed for namelist of
%               stocks
%	R14 confirmed, including SP1
%   Previous Revisions:  Slight change in legend;  turned off tex interpreter


% beginning commands
format bank;
line = '------------------------------';
echo on;

%%   Check for input data----------------------------------------------

if nargin <3;
    %   Insert date range
    startdate = datenum('Jan 1 1999');
    enddate = datenum(today);
    periodicity =  'd';         %'d' for daily values.
    disp('Using default dates; from January 1, 1999 to most recent day.');
else
    startdate = datenum( varargin(1) );
    enddate = datenum( varargin(2) );
    periodicity = varargin{3};           %note: direct cell reference, ensures character array output
end

%%   names of stocks, periodicity, time period

if nargin <4;
    
   %--edit here to retrieve different stocks------------
   stocks.aname = 'GM';
   stocks.bname = '^DJI';
   stocks.cname = '^IXIC';     %changed Mar 2005, as Yahoo finance changed the symbol
else
   stocks.aname = varargin{4}{1};
   stocks.bname = varargin{4}{2};
   stocks.cname = varargin{4}{3} ;
end;

%   periodicity information--------------------------------------------
stocks.startdate = startdate;
stocks.enddate = enddate;
stocks.periodicity = periodicity;

disp(line);
disp('Get Stocks Function, from Business Economics Toolbox');
disp(stocks);

%----------------------------------------------------------------------
%%               Analysis
%----------------------------------------------------------------------

disp('... connecting to financial data server.');
stocks = FetchData(stocks);

disp('...   calculating return statisitcs.');
stocks = CalcReturn(stocks);
stocks = PortStats(stocks);

%----------------------------------------------------------------------
%% Charting
%----------------------------------------------------------------------

disp('...     charting data.');
[h] = ChartData(stocks);

%% closing information

disp('Stock information structure in workspace.');
disp(line);
%-----------------------------------------------------------------------
%%                           Functions
%-----------------------------------------------------------------------

function stocks = FetchData(stocks)
%   Connect to data source---------------------------------------------
connect = yahoo;

%   Once connection established, get data using "fetch" command--------
%   "fetch" here gets a two-column vector; 
%   first column is dates, second is prices------


%   Get selected stock data; [default is GM, DJI, and Nasdaq] 

stocks.a1 = fetch(connect, stocks.aname, 'Close', stocks.startdate, stocks.enddate, stocks.periodicity);

stocks.b1 = fetch(connect, stocks.bname, 'Close', stocks.startdate, stocks.enddate, stocks.periodicity);

stocks.c1 = fetch(connect, stocks.cname, 'Close', stocks.startdate, stocks.enddate, stocks.periodicity);

disp('Stock data fetched from financial data server.')
%   Get Order Correct-----------------------------

%   Confirm right order--2nd column is prices, 1st is dates.
%   Most recent price information is at top of vector from "fetch" command;
%   But... TICK2RET assumes the first row is the oldest observation, and the last row is the most
%   recent. 
%   EWSTATS also assumes most recent price is last observation.
%   Therefore, must "flip" vector so last item is last observation.

stocks.a = flipud(stocks.a1);
stocks.b = flipud(stocks.b1);
stocks.c = flipud(stocks.c1);

%-----------------------------------------------------------------------
%% Functions
%-----------------------------------------------------------------------

function stocks = CalcReturn(stocks)
%   using financial and statistical theory, calculate distribution stats
%   ticktoret: converts price data ("tick") to returns (decimal form)
%    [RetSeries, RetIntervals] = tick2ret(TickSeries, TickTimes)
%   EWSTATS: Expected return, covariance, and number of observations; from return time series.
%   Note: "expected" is calculated using probabilities; equally-weighted
%   observations implies expected return = mean(return). Our implementation
%   of EWSTATS provides no weights, so the "expected" return is the
%   arithmetic mean.



[stocks.aret, stocks.aInt] = tick2ret(stocks.a(:,2), stocks.a(:,1));

[stocks.bret, stocks.bInt] = tick2ret(stocks.b(:,2), stocks.b(:,1));

[stocks.cret, stocks.cInt] = tick2ret(stocks.c(:,2), stocks.c(:,1));


%-----------------------------------------------------------------------
%---------EWSTATS portfolio analysis------------------------------------

function stocks = PortStats(stocks)

% Find shortest series---------------------------

lengthstocks = [length(stocks.aret), length(stocks.bret), length(stocks.cret)];
minlength = min(lengthstocks); 
trimmedstart = lengthstocks - minlength + 1;    %must start on first observation

%   Trim series to minimum similar length for return series
%   Rev March 2005: clarified and corrected message.
if sum(trimmedstart)>0
    disp(['Data lengths unequal. For comparison chart, trimmed observations of: ']);
    disp(num2str( trimmedstart - 1));
end

%   Assemble Return Series
RetSeries = [stocks.aret(trimmedstart(1):end), stocks.bret(trimmedstart(2):end), ...
        stocks.cret(trimmedstart(3):end)];
DecayFactor = 1             %  1 is default, and is linear average
WindowLength = 220       %   previous: used 30 for daily data;
                                            % this version: used 220 for
                                            % approximate trading days in a
                                            % year.

%   Calculate Statistics; Use financial toolbox

try
    [stocks.ExpReturn, stocks.ExpCovariance, stocks.NumEffObs] = ewstats(RetSeries, ...
                                            DecayFactor, WindowLength);
catch
    warning('Unable to calculate statistics. Financial Toolbox may not be installed.');
end
%   Summarize data on return, volatility, end prices

stocks.n_stocks = 1:3;


disp('---Series, End Prices, Return (percent), and Volatility (std. dev. of return, percent)---');

stocks.labels = {stocks.aname stocks.bname stocks.cname};
disp(stocks.labels);

end_prices = [stocks.a(end) stocks.b(end) stocks.c(end)];
                                       
disp('--expected return, per cent--');
disp(100*stocks.ExpReturn)

disp('---periodicity of data, and number of effective observations----');
disp(stocks.periodicity);
disp(stocks.NumEffObs)

disp('---Return Volatility (Standard Deviation of Returns)----------------------');

stocks.STDVec = sqrt(diag(stocks.ExpCovariance) );
disp(stocks.STDVec);

%   Revisions March 2005: added std dev and correlations. See ewstats help.
disp('---Correlations and Covariance--');
stocks.CorrMat = stocks.ExpCovariance./( stocks.STDVec*stocks.STDVec' );
disp('Correlation Matrix');
disp(stocks.CorrMat); 

disp('Raw Covariance Matrix (times 100)');
disp(100*stocks.ExpCovariance)

echo off;

%------------------------------------------------------------------------------
%---------------- Chart Data ---------------------------------------------
function [h] = ChartData(stocks)

%   creates figures; returns vector of figure handles

%   Create bar chart----------------------------------------
%   Return bar chart

h(1) = figure;
subplot(2,1,1);
bar(100* stocks.ExpReturn, 'g');
title('Return, per cent', 'fontweight', 'bold');
set(gca, 'XTickLabel', stocks.labels);

%   key info
text(0.7, -0.19, ['periodicity: ', stocks.periodicity], 'units', 'normalized');

%   volatility bar chart
subplot(2,1,2);
bar(100 * diag(stocks.ExpCovariance), 'r');
title('Volatility (Variance), per cent', 'fontweight', 'bold');
set(gca, 'XTickLabel', stocks.labels);
text(0.0, -0.19, ['GetStocks from Business Economics Toolbox'], 'units', 'normalized');

%   Create indexed price chart (note: not trimmed) ------------------------------
stocks.aopen = stocks.a(1,2);      %first data pair are (date, price)
stocks.bopen = stocks.b(1,2);      %first data pair are (date, price)
stocks.copen = stocks.c(1,2);      %first data pair are (date, price)


h(2) = figure;
plot( stocks.a(:,1), 100*(stocks.a(:,2))/stocks.aopen, ...
    stocks.b(:,1), 100*(stocks.b(:,2))/stocks.bopen, ...
    stocks.c(:,1), 100*(stocks.c(:, 2))/stocks.copen );
title('Comparison of Price Changes', 'fontweight', 'bold');

text(0.02, 0.04, ['GetStocks from Business Economics Toolbox'], 'units', 'normalized', ...
    'fontangle', 'italic');

%   turn off the tex interpreter to avoid misinterpretation of ^DJI, etc.
legend(stocks.labels,'Interpreter','None');

ylabel('Price (starting price = 100)');
xlabel('time');
%   Mar 2005 revision: datetick limits
datetick('x', 'QQ-YYYY', 'keeplimits');


%   Create FTS Interactive Chart---------------------------------
%   can be omitted if FTS toolbox not installed; "try... catch" coding will
%   skip this step if no FTS toolbox without loss of data.

%   revisions March 2005: try... catch; improved fts object

%   create financial toolbox "object"
try
%     stockt = fints(stocks.a);
    stockt = fints(stocks.a(:,1), stocks.a(:,2),  stocks.labels{1}, 'd');

    % chart using fts chart command
    %     figure;             % unclear why needed to prevent chartfts from changing previous window
    [HAXES, HFIG] = chartfts(stockt);
    title(HAXES, [ char(stocks.aname), ' Interactive Chart' ], 'fontweight', 'bold');
    %     xlabel('Closing Price');

catch
    warning('FTS Toolbox not installed. Skipping interactive chart. All data preserved.');
end


%   ---------------------end-----------------------------------------------