function [projections, inputs] = TrendProject(base, rate, deviation, numperiods)
%TREND PROJECTION Function, projects baseline, high, and low growth trends
%   Example:    a = TrendProject(100, .10, .05, 25)
%               [a, b] = TrendProject
%   In the first example, 100 is the base revenue, 10% is the base growth rate, 
%   and 5% is the deviation from that base (calculated geometrically, as in
%   the high growth rate is 1+deviation times the base growth rate.)
%   Output matrix is a 3-columns x numperiods-rows matrix; Second output is a 
%   structure of inputs.
%   In the second example, a dialogue box opens up to ask for inputs.
%   The function (under this option) causes one figure to be created plotting 
%   three revenue projections.
%   Reference: Anderson, Business Economics and Finance, CRC Press 2004,
%   chapter 10.
%  
%   PLA June 9, 2003; renamed 18 Dec 2003; 
%   tested R14 Prerelease 11 May 2004, PLA
%   (c) 2003, 2004 Anderson Economic Group, LLC
%   part of Business Economics Toolbox
%   For use by license only.
%
%   Note: "project" is reserved for mapping toolbox.
%   See also: ItoProject, JumpProject

%-------------------------------------------------------------------
%   I. Get Assumptions and Check Data; Set graphmarker flag
%-------------------------------------------------------------------

if nargin >4
    error('Too many arguments. Enter base amount; rate and deviation as decimals; then number of periods.');
elseif nargin ==4
    disp(['Using user-specified assumptions ...']);
    inputs = struct('base', base, 'rate', rate, 'deviation', deviation, 'numperiods', numperiods);
    graphmarker = 0;
elseif nargin <4
    disp(['Less than 4 arguments given; starting dialogue box.']);
    inputs = dialogue;
    graphmarker = 1;

end

%-------------------------------------------------------------------
%   II. Find Year
%-------------------------------------------------------------------

c = clock;
tstart = c(1);

%   set periods
t = [tstart:1:tstart + (inputs.numperiods-1)];

%-------------------------------------------------------------------
%   III. Run growth calculations three times (uses subfunctions)
%-------------------------------------------------------------------

projections = calc_growth(inputs);

%   Display revenue matrix; columns are projections, rows are periods
disp(projections);

%-------------------------------------------------------------------
%   IV. Plotting
%-------------------------------------------------------------------

%   check to see if graphing is required; see section I. above.
switch graphmarker
    case 0
        %   No plotting
    case 1
        %  Plotting below
            
        %   labels
        labels = {'high', 'medium', 'low'};
        % thousands = 1000;
        
        figure,
        plot(t, projections(:,1), ':', t, projections(:,2), t, projections(:,3), ':', 'linewidth', 2 );
        
        legend(labels);
        title('Projections, 3 Scenarios', 'fontweight', 'bold');
        printdata = ['Business Economics Toolbox; Printed on ', date];
        xlabel('years');
        ylabel('Projected Amounts');
        text(0, -.1, printdata, 'fontangle', 'italic', 'units', 'normalized');
end

%---------------------------------------------------------------------
%--              Functions                                          --
%---------------------------------------------------------------------
function inputs = dialogue

%   AEG notes: From Dialogue Template 17 Dec 2001

disp('-------------------------------------------------');

%   Input dialogue--Note prompts and default values are entered into a cell array

%   Create cell arrays and define dialogue box
prompt={'Enter Base Year Revenue', 'Enter Revenue Growth Rate, Base Scenario',...
        'Enter the likely deviation from the base growth rate (as a decimal):'...
        'Enter number of periods:'};
%   Default values
def={'500000','.20', '.10', '25'};
%   Title on Box
dlgTitle='Inputs for Revenue Projection Function';
%   Number of lines for each input
lineNo=1;

%    Define options for dialogue box
AddOpts.Resize='on';
AddOpts.WindowStyle='normal';
AddOpts.Interpreter='tex';

%    Input dialogue command
answer=inputdlg(prompt,dlgTitle,lineNo,def,AddOpts);
   

   
%       Interpret Answer from dialogue; Note need to change strings from input dialogue to
%       numbers; note that using curly brackets in addressing cell contents provides
%       direct contents (in this case, strings), rather than cells.
   
base        =   str2num( answer{1} );
rate        =   str2num( answer{2} ); 
deviation   =   str2num( answer{3} );
numperiods  =   str2num( answer{4} );


inputs = struct('base', base, 'rate', rate, 'deviation', deviation, 'numperiods', numperiods);
% disp(['Using inputs: ', inputs]);     % Cannot display structure this way



%   -----------------------------------------------------------------------
%   calc_growth
%   -----------------------------------------------------------------------
function projections = calc_growth(inputs)
%   base case, high, low


for i=1:inputs.numperiods
    rev(i) = inputs.base * (1+inputs.rate)^(i-1);
    rev_high(i) = inputs.base * (1+inputs.rate*(1+inputs.deviation))^(i-1);
    rev_low(i) = inputs.base * (1+inputs.rate*(1-inputs.deviation))^(i-1);
end


projections = [rev_high' rev' rev_low'];

%   -----------------------------------------------------------------------