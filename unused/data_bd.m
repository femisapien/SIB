%DATA_BD
%   Creates valuation data structure from workspace variables.
%   Resulting data structure can be used in VAL_BD (for beer distributors)
%   or can be modified for use in other valuation tasks.
%   Note that data must already be in workspace for command to work.
%   
%   uses MM toolbox (mmv2struct); can use STRUCT instead.
%   See also VAL_BD
%
%   PLA June 9, 2003
%   (c) 2003 Anderson Economic Group, 
%   part of Business Economics Toolbox
%   Use by license only.



%---------------------------------------------------
%   I. Get intended filename and any notes
%---------------------------------------------------


filenamestring = input('Enter name of file:  ', 's');



%--------------------------------------------------
%   II. Check individual data variables for
%       existence and reasonableness
%---------------------------------------------------

disp('Checking for necessary data in workspace ...');

%   Insert placeholders, or warn user, for certain variables

if exist('name_of_case')
  %use entered data
else  
    warning('Missing name_of_case variable.');
end

%   price to retailer, if necessary to calculate
if exist('ptr')
    %use entered data
    messtemp = ['Using entered PTR ', num2str(ptr), '.'];
    disp(messtemp);
    clear messtemp;
else
    ptr=sales_rev_base/sales_case_base;
    disp('Using calculated PTR.');
end
%   check amount
if ptr > 30
    warning('Calculated price to retailer exceeds $30. Recheck input data.');
elseif ptr < 10
    warning('Calculated price to retailer less than $5. Recheck input data.');
end

%   salable assets-----------
if exist('SalableAssets')
    %use entered data
else
    SalableAssets = 25000;
    warning('No Salable Assets Entered. Using placeholder value of $25,000.');
end

%   discount rate on liquidation
if exist('discount_rate_liq_sales')
    %use entered data
else
    discount_rate_liq_sales = .25;
    warning('No discount rate on liquidation of assets entered. Using placeholder value of 25%.');
end

%   growth rates and wacc------
if growth_mid >1
    warning('Growth rates should be entered as decimals, such as ".05" rather than "5%".');
elseif (growth_mid) < 0
    disp('Growth rate entered as negative; check value.');
end


if wacc_low >1
    warning('Cost-of-capital and growth rates should be entered as decimals.');
elseif (wacc_low*discount_rate_close) < 0
    warning('Cost-of-capital and discount rates should be positive values.');
end

%   substitution parameters-------------
if exist('eps_sub_ratio')
    %use entered data
else
    eps_sub_ratio = 0.65;    %AEG estimate from past work.
    warning('No ratio of net earnings on substituted brands entered. Using placeholder value of 67%.');
end

if exist('sub_rate')
    %use entered data
else
    sub_rate = 0.9;    
    warning('No substituion rate entered. Using placeholder value of 90%.');
end

%   Forecast horizon for FCF methods
if exist('numperiods')
    %use entered data
else
    numperiods = 10;    
    warning('Number of periods for forecasting cash flow not entered. Using placeholder value of 10 years.');
end


%------------------------------------------------------------------------
%   III. Check number of inputs
%---------------------------------------------------
   
keyinputs = {sales_rev_base, sales_case_base, ptr, sales_trend, ...
    SalableAssets, discount_rate_liq_sales, sales_decay_rate, discount_rate_close, ...
    earnings_pretax_share, earnings_pretax, ...
    growth_low, growth_high, growth_mid, numperiods, ...
    case_mult_low, case_mult_high, ...
    income_tax_rate, eps_sub_ratio, sub_rate, ptr_sub, ...
    wacc, wacc_low, wacc_high, lost_profit_alt};


if size(keyinputs, 2) < 24
    warning('May be missing field of input structure.');
end

clear keyinputs;

%---------------------------------------------------
%   IV. create structure
%---------------------------------------------------

%   note string variables are added here, while checkdata section 
%   checks to see number of numeric array variables.

filenametemp = mmv2struct(name_of_case, sales_rev_base, sales_case_base, ptr, sales_trend, ...
    SalableAssets, discount_rate_liq_sales, sales_decay_rate, discount_rate_close, ...
    earnings_pretax_share, earnings_pretax, ...
    growth_low, growth_high, growth_mid, numperiods, ...
    case_mult_low, case_mult_high, ...
    income_tax_rate, eps_sub_ratio, sub_rate, ptr_sub, ...
    wacc, wacc_low, wacc_high, lost_profit_alt);



namingcommand = [filenamestring, ' = filenametemp'];
eval(namingcommand);
clear filenametemp;

message = ['Structure ', filenamestring, ' in workspace.'];
disp(message);

%---------------------------------------------------
%   V. Append to .mat file (optional)
%---------------------------------------------------

%   Appending to .mat file

% After creating a number of structures, you may want to add them to a .mat file. If so, the 
% following command may be a guide:
% 

% save valinformation.mat samplebd1         %first time; creates .mat file
% save valinformation.mat samplebd2 -append %subsequent times; appends data to
%                                           %existing file

% where "valinformation.mat" is a filename,  "samplebd" is the variable, and -append 
% indicates the variable should be appended to the existing contents of the .mat file.

%---End------------------------------------------------







