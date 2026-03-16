%   Initialize Iterative Ad Valorem Tax and Value Model
%   Initializes and simulates ad valorem tax and value Simulink model, in 
%   Business Economics Toolbox.
%   
%   (c) 2003, 2004, 2005 Anderson Economic Group LLC
%   Part of Business Economics Toolbox; for use by license only.
%   Reference: Business Economics and Finance, by Patrick L. Anderson
%   CRC Press, 2004. http://www.crcpress.com. 

%  R14 check, Dan Li 17 May, 2004; confirmed R14SP1 March 2005
%  Add Tstep=1
%  substitute Xlabel, Ylabel to xlabel, ylabel. R14 is more case sensitive
%  line 38 sim(..), supress Tstep due to warning that fixvalue solveer
%  does not support this format of timespan
%-------------------------------------------------



%------------------------------------------------------------
%   I. Initiate
%------------------------------------------------------------

Tstart = 0
Tstop = 10

modelname = 'iterative_taxvalue';

%   Variables

RentableSpace = 14032
AvgRent = 16.90
vacancy = .25
expense_ratio = .25
initial_value_guess = 1000000
upper_val = 10*initial_value_guess

%------------------------------------------------------------
%   II. Simulate
%------------------------------------------------------------
%
sset = simset('SrcWorkspace','current');
%sim(modelname, [Tstart:Tstep:Tstop], sset, []);
sim(modelname, [Tstart Tstop], sset, []);

display('Model Simulated.')
whos

line = '----------------------------';
display(line);
display('Results:')

tax_iterations
EBIT_iterations
value_iterations
display(line);

%-------------------------------------------------------------
%	III. Graph Results
%-------------------------------------------------------------

display('Graphing Results.');

figure, 
subplot(2,1,1)
plot(tout, EBIT_iterations/1000), 
title('Property Tax Iterations', 'fontweight', 'bold');
% Xlabel('Iterations'); 
ylabel('Value, $Thousands');
title('Iterations on Market Value of Real Estate Concern', 'fontweight', 'bold');

subplot(2,1,2)
plot(tout, tax_iterations/1000), 
title('Property Tax Iterations', 'fontweight', 'bold');
xlabel('Iterations'); ylabel('Property Taxes, $Thousands');
title('Iterations on Ad Valorem Property Taxes', 'fontweight', 'bold');

%   End of Callback

