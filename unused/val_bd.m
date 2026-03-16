function [values, valdata] = val_bd(valinputs);
%VALUATION of BEER DISTRIBUTORS by multiple methods function, 
%   For use with valuation data input structure
%   created by DATA_BD or similar script, or manually.
%
%   uses MM toolbox (mmv2struct), STRUCT can be used instead; 
%   financial toolbox (pvvar);
%   Business Economics Toolbox (TrendProject);
%   See also VAL_BD
%
%   PLA June 12, 2003; revised September 1, 2005
%   (c) 2003, 2005 Anderson Economic Group, 
%   part of Business Economics Toolbox
%   For Use by license only.


   
% ----------------------------o------------------------------------------
% program notes:
% Uses the following functions:
%  PresentVal = pvvar(CashFlow, Rate, IrrCFDates);  %Financial Toolbox
%  structure = mmv2struct(...vectors ...}           %MM toolbox;
%                                                   %can use STRUCT
%                                                   instead.
%  [projections, inputs] =TrendProject(base, rate, deviation, numperiods)   
%                                           % Business Economics Toolbox
%
%       Outputs three columns, the middle of which is the base projection, 
%       with no deviation. (Do not know of matlab equivalent function.)
% 
% 
% 
% -----------------------------------------------------------------------

%% Load Input Values for Valuation Methods, if not in function


disp('-----------------------------------------------');
if nargin <1
    disp('No Input Structure supplied. Using default if available.');
    load becks318;
    mmv2struct(bertoline);
else
    mmv2struct(valinputs);
    
end
% ------------------------------------------------------------
%   Check for, and echo, name of case

if exist('name_of_case')
    disp(name_of_case);
else  
    warning('Missing name_of_case variable.');
end


% Parameter for number of periods in forecast horizon

if exist('numperiods')
    %use entered data
    messtemp = ['Using entered forecast period of ', num2str(numperiods), '.'];
    disp(messtemp);
    clear messtemp;
else
    numperiods = 10;
    disp('Using default forecast period of 10 years for future cash flows.');
end

%   price to retailer, if necessary to calculate
if exist('ptr')
    %use entered data
    messtemp = ['Using entered PTR: ', num2str(ptr), '.'];
    disp(messtemp);
    clear messtemp;
else
    ptr=sales_rev_base/sales_case_base;
    disp('Using calculated PTR.');
    %   check amount
    if ptr > 30
        warning('Calculated price to retailer exceeds $30. Recheck input data.');
    elseif ptr < 10
        warning('Calculated price to retailer less than $5. Recheck input data.');
    end
end

%   price to retailer--substitute brand, if not entered
if exist('ptr_sub')
    %use entered data
    messtemp = ['Using entered PTR for sub brand: ', num2str(ptr_sub), '.'];
    disp(messtemp);
    clear messtemp;
else
    ptr_sub=17;
    disp(['Using default PTR for sub brand of: ', num2str(ptr_sub), '.']);
end
%   check amount
if ptr_sub > 30
    warning('Price to retailer of sub brand exceeds $30. Recheck input data.');
elseif ptr_sub < 10
    warning('Price to retailer of sub brand less than $5. Recheck input data.');
end






% -----------------------------o-------------------------------

%% Utilize various valuation methodologies--see subfunctions below


%% Method 1: Liquidation

Val_Liq = val_liq(SalableAssets, discount_rate_liq_sales);


% __________________________________________________________________________________________________________

% Method 2: 5-year lost profits, with adjustment

% Projects sales (cases) over five years, assuming wind-down of business and substitution;
% full-profit sales at rapidly declining rate
% substitution sales at lower profit margin (than imported beer)

sub_time = [1:5];

[sales_sub sales_adj_current sales_adj_sub ] = SalesSub(sub_time, sub_rate, sales_case_base, sales_decay_rate, ...
    sales_trend, name_of_case);


[val_5_adj, cf_adj, earnings_sub] = EarningsSub(eps_sub_ratio, earnings_pretax_share, ptr, ptr_sub, ...
    sales_adj_current, sales_adj_sub, discount_rate_close);

%   Note: directly entered vw calculations use field in structure: lost_profit_alt


% __________________________________________________________________________________________________________

%% Method 3: Per Case Model (low)

Val_PerCase_Low = sales_case_base*case_mult_low;


% __________________________________________________________________________________________________________

% Method 4: Per Case Model (high)

Val_PerCase_High = sales_case_base*case_mult_high;


% __________________________________________________________________________________________________________

%% Method 5: FCFF - low---uses conservative growth assumptions, and high
% discount rate

%note: TrendProject produces three cash flows in the first output matrix;
%we use the middle one (without the deviation indicated by the third
%argument)


[CF_low, CF_low_info] = TrendProject(earnings_pretax, growth_low, .05, numperiods); 
CF_low = CF_low(:,2);

Val_FCFF_low = pvvar(CF_low, wacc_high);

% __________________________________________________________________________________________________________

% Method 6: FCFF_mid--used middle growth projection, and
% directly-estimated WACC discount

[CF_mid, CF_mid_info] = TrendProject(earnings_pretax, sales_trend, .05, numperiods); 
CF_mid = CF_mid(:,2);


% %   calculate wacc as mean of low and high estimates
% wacc = mean([wacc_low, wacc_high]);

Val_FCFF_mid = pvvar(CF_mid, wacc);


% __________________________________________________________________________________________________________

% Method 7: FCFF - high--uses optimistic growth projections, and low
% discount rate

[CF_high, CF_high_info] = TrendProject(earnings_pretax, growth_high, .05, numperiods); 
CF_high = CF_high(:,2);


Val_FCFF_high = pvvar(CF_high, wacc_low);


%% __________________________________________________________________________________________________________
%   Summarize data and labels 

values=[Val_Liq;
val_5_adj;
lost_profit_alt;
Val_PerCase_Low;
Val_PerCase_High;
Val_FCFF_low;
Val_FCFF_mid;
Val_FCFF_high];


%   edited 17 mar to use: lost_profit_alt rather than val_5_adj

likelyvalues=[lost_profit_alt;
Val_FCFF_mid;
Val_FCFF_high];


%   labeling info

method_labels={'Liquidation', '5-Year-Adjust', 'Lost Profits Alt', 'Per-case Low', 'Per-case High', ...
        'Net Earnings Low','Net Earnings Mid','Net Earnings High'};

likely_labels{1}=['Lower bound: Lost Profits'];
likely_labels{2}=['Best Estimate:'];
likely_labels{3}=['Upper bound: Optimistic Estimate'];

printdate2 = ['printed on: ',  datestr(now, 26),  '.'];

%   Note: cell array, for use in plotting
case_info{1,1} = name_of_case;
case_info{2,1} = ['Base year case sales: ', num2str(sales_case_base)];
case_info{3,1} = ['Sales growth trend: ', num2str(sales_trend*100), '%'];
  
%--------------------------------------------------------------------------
%%   Organize data into structure

valdata = mmv2struct(name_of_case, sales_rev_base, sales_case_base, ptr, sales_trend, ...
    SalableAssets, discount_rate_liq_sales, ...
    earnings_pretax_share, earnings_pretax, ...
    growth_low, growth_high, growth_mid, ...
    sales_sub, sales_adj_current, sales_adj_sub, ...
    eps_sub_ratio, earnings_sub, sub_rate, sales_decay_rate, ...
    case_mult_low, case_mult_high, ...
    wacc, wacc_low, wacc_high, ...
    Val_Liq, val_5_adj, lost_profit_alt, Val_PerCase_Low, Val_PerCase_High, ...
    numperiods, CF_low, Val_FCFF_low, ...
    CF_mid, Val_FCFF_mid, CF_high, Val_FCFF_high);

assignin('base', 'valdata', valdata);
disp('Structure "valdata" in workspace summarizes analyis.');
disp('----------------------------------------------------');
% __________________________________________________________________________________________________________

%% Graph the results

thousands = 1000;


%---------------all plausible, for internal use

figure;

%   set figure window title (visible) and figure property tag (invisible)
tagvals = ['Plausible Values: ', name_of_case];    %Insert name on this line
set(gcf, 'Name', tagvals, 'Tag', tagvals);


bar(values./thousands,'b')

bar_title = {'Plausible Values'};
title(bar_title, 'fontweight','bold','fontname','Times New Roman','fontsize',12);
ylabel('Value ($thousands)','fontweight','bold','fontname','Times New Roman','fontsize',10);
xlabel('Valuation Method','fontweight','bold','fontname','Times New Roman','fontsize',10);
set(gca,'XLim',[0.5 8.5]);

% set(gca,'YLim',[0 6]);
% set(gca,'Ytick',[],'YTickLabel',{},'box','off','fontname','Times New Roman','fontsize',9);

set(gca,'Xtick',[1 2 3 4 5 6 7 8],'XTickLabel',(method_labels),'box','off','fontname','Times New Roman','fontsize',8);

text(0.1,0.9, case_info,'units', 'normalized', 'fontangle','italic','fontname','Times New Roman','fontsize',12);
text(-0.03,-0.08,'Analysis: Anderson Economic Group','units', 'normalized','fontangle','italic','fontname','Times New Roman','fontsize',10);
text(0.8,-0.08, printdate2,'units', 'normalized','fontangle','italic','fontname','Times New Roman','fontsize',10);

orient landscape;


%----------------specific bar graphs


figure;


%   set figure window title (visible) and figure property tag (invisible)
tagvals2 = ['Likely Values: ', name_of_case];    %Insert name on this line
set(gcf, 'Name', tagvals2, 'Tag', tagvals2);

bar(likelyvalues./thousands,'r')

bar_title2 = {'Likely Values', case_info{1} };  %note direct address of cell using curlies
title(bar_title2, 'fontweight','bold','fontname','Times New Roman','fontsize',12);
ylabel('Value ($thousands)','fontweight','bold','fontname','Times New Roman','fontsize',10);
xlabel('Valuation Method','fontweight','bold','fontname','Times New Roman','fontsize',10);
set(gca,'XLim',[0.5 3.5]);

% set(gca,'YLim',[0 6]);
% set(gca,'Ytick',[],'YTickLabel',{},'box','off','fontname','Times New Roman','fontsize',9);

set(gca,'Xtick',[1 2 3],'XTickLabel',(likely_labels),'box','off','fontname','Times New Roman','fontsize',8);

text(0.1,0.9, case_info,'units', 'normalized', 'fontangle','italic','fontname','Times New Roman','fontsize',12);
text(-0.03,-0.08,'Analysis: Anderson Economic Group','units', 'normalized','fontangle','italic','fontname','Times New Roman','fontsize',10);
text(0.8,-0.08, printdate2,'units', 'normalized','fontangle','italic','fontname','Times New Roman','fontsize',10);

orient landscape;

%--------------------------------------------------------------------------
%%----------------Functions-------------------------------------------------
%--------------------------------------------------------------------------

function Val_Liq = val_liq(SalableAssets, discount_rate_liq_sales);

Val_Liq = SalableAssets*(1-discount_rate_liq_sales); 
% Note: Saleable Assets (non-inventory)


%--------------------------------------------------------------------------
%-
function [sales_sub, sales_adj_current, sales_adj_sub ] = SalesSub(sub_time, sub_rate, ...
    sales_case_base, sales_decay_rate, sales_trend, name_of_case)

tindex=size(sub_time, 2);   %create index for number of periods

for i = 1:tindex
    sales_trend_current(i) = sales_case_base*((1+sales_trend)^i);
    sales_adj_current(i) = sales_trend_current(i)*((1-sales_decay_rate)^i);
    sales_adj_sub(i) = (sales_trend_current(i)-sales_adj_current(i))*sub_rate;
end



sales_sub = sales_adj_current + sales_adj_sub;

%   graph sales in sub scenario
%   Note: cell array, for use in plotting
sub_info{1,1} = name_of_case;
sub_info{2,1} = ['Sales Decay Rate, Substitution Scenario: ', num2str(sales_decay_rate*100), '%'];
sub_info{3,1} = ['Sales growth trend: ', num2str(sales_trend*100), '%'];

figure
subplot(2,1,1)
plot(sub_time, sales_adj_current, 'r', sub_time, sales_adj_sub, 'b');
legend('current', 'substitute');
title('Case Sales of Current and Substitute brands');
subplot(2,1,2)
plot(sub_time, sales_sub, 'g', sub_time, sales_trend_current,'c.-', 'linewidth', 2); 
legend('Substitution Scenario', 'Current Sales Trend');
title('total case sales, substitution method');
set(gcf, 'Name', 'Substitution Sales', 'Tag', 'Substitution');
text(0.05,0.30, sub_info,'units', 'normalized', 'fontangle','italic','fontname','Times New Roman','fontsize',12);




%--------------------------------------------------------------------------
%----

function [val_5_adj, cf_adj, earnings_sub] = EarningsSub(eps_sub_ratio, earnings_pretax_share, ptr, ptr_sub, ...
    sales_adj_current, sales_adj_sub, discount_rate_close);
%   calc net earnings in sub scenario; valuation

%   earnings rate on substitute brands, calculated as a ratio of the
%   earnings rate on current brand; note ptr is different for sub brand
%   also
earnings_sub = eps_sub_ratio * earnings_pretax_share;    

%   earnings cash flows, current and sub brands
cf_adj_current  = earnings_pretax_share.*sales_adj_current*ptr;
cf_adj_sub      = earnings_sub.*sales_adj_sub*ptr_sub;

%   earnings stream totaled from both brands
cf_adj = cf_adj_current + cf_adj_sub;

%   valuation as discounted sum
val_5_adj = pvvar(cf_adj, discount_rate_close);

%   Graph cash flow 
CFS = [cf_adj_current' cf_adj_sub'];
figure;
bar(CFS, 'stacked');
legend('Cash flow from current brand', 'Cash flow from substitute');
title('Earnings from Current and Substitute Brands');
set(gcf, 'Name', 'Substitution Scenario Earnings', 'Tag', 'Sub Earnings');








