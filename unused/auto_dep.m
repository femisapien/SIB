function [dep_sched] = auto_dep(cost);
%   Auto depreciation as function of original cost of vehicle;
%   assuming DDB(10 years), with 20% salvage; 
%   also produces SL(5) with half-year convention and 10% salvage; 
%   [Based on standard Internal Revenue Code MACRS depreciation for cars; does
%   not incorporate "luxury" vehicle limitations or expensing.]
%   Also produces 150DB 10 year "slow" depreciation to 22% salvage.
%   Example: [a] = auto_dep(40000)
%   ...produces three graphs, depreciation series, and a structure called
%   "dep_sched" with additional data.
%
%   PLA, 21 May 2002; minor revision March 2005
%   (c) 2003, 2005 Anderson Economic Group. Part of Business Economics Toolbox.
%   Use by license only.


%   key assumptions

if nargin<1
cost = 40000
disp('---------Missing original value.  Using $40,000 as a default.-----------');
end


salvage = .2 * cost;
salvage_irc = .1 * cost;
salvage_b = .22 * cost;

life = 10;
life_irc = 5;
years = [1:1:(1+life)];

factor = 2;     %use to create declining balance factor; 2 means Double Declining Balance
factor_b = 1.5; %no factor for IRC; use straight-line; 1.5 for "slow" depreciation


%   ---------------------------calculate depreciation 4 ways:-------------------------------

%   first way
%   note: add zeros at end of series to make sure same length when plotting

dep_series_a = depgendb(cost, salvage, life, factor);
dep_series = [dep_series_a, 0];
cumdep = cumsum(dep_series)
value_series = repmat(cost, 1, length(years)) - cumdep;

%   second way
dep_series_hyc = [(.5 * dep_series_a ), 0] + [0, (.5* dep_series_a)];

%   third way
dep_irc = depstln(cost, salvage_irc, life_irc);
dep_series_irc_a = [ repmat(dep_irc, [1, life_irc]), zeros(1, (life-life_irc)) ];
dep_series_irc_hyc = [(.5 * dep_series_irc_a ), 0] + [0, (.5* dep_series_irc_a)];

%   fourth way--good resale vehicles ("slow")
dep_series_b1 = depgendb(cost, salvage_b, life, factor_b); %trouble here?
dep_series_b = [dep_series_b1, 0];
cumdep_b = cumsum(dep_series_b)
value_series_b = repmat(cost, 1, length(years)) - cumdep_b;

whos;

%   Note: Matlab description:  Depreciation = depgendb(Cost, Salvage, Life, Factor)
%
% Cost: Cost of the asset.
% Salvage: Estimated salvage value of the asset.
% Life: Number of periods over which the asset is depreciated.
% Factor: Depreciation factor. Factor = 2 uses the double-declining-balance
% method.
%
%    SL = DEPSTLN(COST,SALVAGE,LIFE) calculates straight line depreciation


%   ---------------------------------------------------------------------------
%   Plots

figure(1), 
subplot(2,1,1), 
plot(years, dep_series);
title('Depreciation schedule, 200DB, 10 years, 20% salvage', 'fontweight', 'bold');
% xlabel('Years');
ylabel('$Depreciation');
subplot(2,1,2), 
plot(years, value_series);
title('Depreciated Value', 'fontweight', 'bold');
xlabel('Years');
ylabel('$Value at End of Year');
text(0.0, -0.2, ['Cost is: $' num2str(cost)], 'units', 'normalized', 'fontangle', 'italic');

figure(2), 
subplot(2,1, 1), plot(years, dep_series_hyc, 'mx');
title('Half-year convention schedules, 10 years DDB and SL(5)', 'fontweight', 'bold');
legend('DDB(10), HYC');
% xlabel('Years');
ylabel('$Depreciation');
subplot(2,1, 2), plot(dep_series_irc_hyc, 'ms');
legend('IRC SL(5), HYC');
xlabel('Years');
ylabel('$Depreciation');
text(0.0, -0.2, ['Cost is: $' num2str(cost)], 'units', 'normalized', 'fontangle', 'italic');

figure(3), 
subplot(2,1, 1), plot(years, dep_series_b, 'g');
title('Good Resale Vehicles, 1.5 DB depreciation with 22% salvage, 10 Years', 'fontweight', 'bold');
legend('150DB, 10Yrs, 22% salvage');
% xlabel('Years');
ylabel('$Depreciation');
subplot(2,1, 2), plot(value_series_b, 'g');
legend('Depreciated Value');
xlabel('Years');
ylabel('$Value at End of Year');
text(0.0, -0.2, ['Cost is: $' num2str(cost) ', slow depreciation'], 'units', 'normalized', 'fontangle', 'italic');

%   ------------------------------------------------------------------------------------
%   Create structure to report (transpose into column vectors)

dep_sched = struct('cost', cost', 'years', years', 'full_year', dep_series', 'half_year', dep_series_hyc', 'irc', dep_series_irc_hyc', 'slow', dep_series_b' );

dep_sched;

%   record fieldnames within schedules
names = fieldnames(dep_sched);

%   create cell array of same data
cell_sched = struct2cell(dep_sched);

% %   assign data to base workspace, so it can be accessed
% assignin('base', 'schedules', schedules);
assignin('base', 'names', names);
assignin('base', 'cell_sched', cell_sched);


% %   need to have all rows of same length for following array:
% printing_sched = [schedules.years schedules.full_year schedules.half_year schedules.slow];
% disp('---------Years,   full-year,      half-year convention depreciation.-----------');
% disp(printing_sched);



