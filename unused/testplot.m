function handles = testplot
%   TestPlot function; generates example plots 
%   for use in testing, and as templates.
%   Annotated line, pie, and bar charts generated, with text strings
%   and adjusted axes. "Handles" is a cell array of figure handles.
%   
%   Reference: Patrick L. Anderson; Business Economics and Finance: Using 
%   Matlab, GIS, and Simulation Models; CRC Press, 2004
%
%   PLA March 6, 2005, version l; confirmed R14SP1
%   (c) 2003, 2004, 2005 Anderson Economic Group, LLC
%   http://www.andersoneconomicgroup.com
%   part of Business Economics Toolbox
%   For use by under license only.

%% main sequence
%---------------------------------------

%   reset error
reseterror

%   create cell array for figure handles
handles = cell(1,5);

%   first plot
f1 = sineplot
handles{1} = f1;

%   second plot
f2 = eitcpieplot
handles{2} = f2;

%   third plot---check base data
f3 = schoolbarplot
handles{3} = f3;

%   fourth plot
f4 = regsubplots
handles{4} = f4;

%   fifth plot
f5 = growthplot
handles{5} = f5;

disp('Test plots completed.')
disp('Cell array of figure handles produced.')

%-------end main sequence-------------------------------

%% Debug Sequence
%   Debug sequence commented out; check comparison
% if lasterr>''
%     try 
%         disp('Starting debug sequence; will capture figure children.');
%         debug
%     catch
%         disp('Debug sequence did not finish.');
%     end
% end






%% function calls

%   ----------------------------------------------------------------------
function reseterror
%   ---------------------------------------------------------------------
%   reset last error (see debug sequence)
lasterr('');

%   ----------------------------------------------------------------------
function f1 = sineplot
%   ----------------------------------------------------------------------
%   first data set and plot; adjusts axes size, text annotation; set
%   figure and window title

t = 1:pi/100:2*pi;

%   first plot
f1=figure;
plot(t, sin(t));

% Reduce the size of the axis within the figure. 
% (See reference section at bottom of m-file)
pos = get(gca,'Position');
set(gca,'Position',[pos(1), .2, pos(3) .65])

%   labeling info
printdate2 = ['printed on: ',  datestr(now, 26),  '.'];

%   set figure window title (visible) and figure property tag (invisible)
tagtest = ['Test Plot: Sine'];    %Insert name on this line
set(gcf, 'Name', tagtest, 'Tag', tagtest);

%   set title and axes labels
title(tagtest, 'fontweight', 'bold');
ylabel('Sine of t');
xlabel('t');

%       insert labeling info into current axis
text(0, -.12, printdate2, 'units', 'normalized', 'fontangle', 'italic');
%   note: trial and error used to place text correctly

%   ----------------------------------------------------------------------
function f2 = eitcpieplot
%   ----------------------------------------------------------------------
%   second data set and plot: pie chart
%   Data from Patrick L. Anderson, "A Hand Up: A Michigan Earned Income Tax
%   Credit," Lansing, MI: Michigan Catholic Conference, 2002; see 
%   http://www.andersoneconomicgroup.com

%   Data: share of labor costs taken by payroll and income taxes
taxshares = [76 9 8 7];
labels = {'net wages', 'employer payroll taxes', 'income taxes', 'employee payroll taxes'};

%   plot
f2= figure,

%   Set up two axes
h1 = axes('Position',[0 0 1 1],'Visible','off');
h2 = axes('Position',[.35 .2 .61 .7]);


% Plot the data on one axes; write the descriptive string in another
axes(h2);
pie(taxshares);

legend(h2, labels, 2);      %puts label in axes h2; positions legend to left
                            %must put legend in axes with data
axes(h1);
datanote(1) = {'Source: Patrick L. Anderson, A Michigan EITC, 2002'};
datanote(2) = {'Base Data: IRS, State of Michigan, CCH Master Tax Guide'};
datanote(3) = {'Single filer, $20,000 wages, Michigan Income Tax Payer, 2002'};
text(0.06, 0.10, datanote, 'units', 'normalized');


%   labeling info
printdate2 = ['printed on: ',  datestr(now, 26),  '.'];

%   set figure window title (visible), axis title (visible) and figure property tag (invisible)
tagtest2 = ['Net Income to Worker; Payroll and Income Taxes'];    %Insert name on this line
set(f2, 'Name', tagtest2, 'Tag', tagtest2);

%   set title 
axes(h2);
Title(tagtest2, 'fontname', 'times new roman', 'fontweight', 'bold', ...
    'HorizontalAlignment', 'center', 'position', [0.20 1.34 0]);
%   note: position acquired through hand moving, then copying vector 
%   from property editor. "Supertitle" or similar function would also work.


%       insert labeling info into current axis
text(0.6, -.11, printdate2, 'units', 'normalized', 'fontangle', 'italic');

%   ----------------------------------------------------------------------
function f3 = schoolbarplot
%   ----------------------------------------------------------------------
%   third data set and plot; bar graph; set position for figure; change
%   labels
%   Data: 1994-2001 (from Patrick L. Anderson, et. al, "Relative Costs of Charter Schools," 
%   Lansing, Anderson Economic Group, 2003. See
%   http://www.andersoneconomicgroup.com

%   Data: 1994-2001
ch_enroll = 4.7;                %enrollment change; MI DoE
ch_price = 15.2;                %109.74/95.29; GDP implicit price deflators, 1994-2001 
                                %source: Federal Reserve Bank of St. Louis: 
ch_op = 39.6;                   %souce: MI DoE
%   Source: 2000 Economic Report of Governor, State Tax Commission, Table
%   A-39; additional STC data
ch_debt = 147.8;                % source: MI State Tax Commission; includes debt, bsm, sf millage
                                % Michigan economic report of the
                                % governor(Table A-39 in 2000 report);
                                % Office of Revenue and Tax Analysis
                                % http://www.michigan.gov/documents/2000AdValorem_52068_7.pdf

change_vector = [ch_enroll ch_price ch_op ch_debt];
change_vector1 = [ch_enroll ch_price 0 0];
change_vector2 = [0 0 ch_op ch_debt];

%   figure
f3 = figure; 
%   set figure window title (visible), axis title (visible) and figure property tag (invisible)
tagtest3 = ['Test Plot: Bar Chart'];    %Insert name on this line
set(gcf, 'Name', tagtest3, 'Tag', tagtest3);


%   plot
bar(change_vector1,'b');
hold on;
bar(change_vector2,'r');
hold off;

%   set title and axes labels

bar_title = {'Michigan K-12 Schools:', 'Prices, Enrollment, and Taxpayer Funding, 1994-2001'};
title(bar_title, 'fontweight','bold','fontname','times new roman','fontsize',14);

ylabel('Percent Change, FY 1994-2001', 'fontweight','bold','fontname','times new roman','fontsize',10);

%   Replace labels for bars
labels = {'Enrollment', 'Prices', 'Operating Revenue', 'Infrastructure Revenue'};    % Note: use cell array, not string vector
set(gca, 'Xticklabel', labels);

%   labeling info (note units for text command are in pixells)
text(0, -8,'Source: Anderson Economic Group','fontangle','italic','fontname','times new roman','fontsize',10);
text(0, -12,'Base Data: MDoE; Michigan STC; FRB St. Louis','fontangle','italic','fontname','times new roman','fontsize',10);

%   labels on bars---from variables
text(0.9, 3, num2str(ch_enroll),'fontweight','bold','fontname','times new roman','fontsize',12);
text(1.9, 13,num2str(ch_price),'fontweight','bold','fontname','times new roman','fontsize',12);
text(2.9, 37.5,num2str(ch_op),'fontweight','bold','fontname','times new roman','fontsize',12);
text(3.9, 145,num2str(ch_debt),'fontweight','bold','fontname','times new roman','fontsize',12);

%   set figure position property (to display on screen)
%   note that the units could be set to normalized, and position settings adjusted, for display on
%   different size screens

set(gcf, 'position', [35   35   757  758], 'units', 'pixels');


%       insert labeling info into current axis (note units are normalized)
printdate2 = ['printed on: ',  datestr(now, 26),  '.'];
printdate3 = {'AEG Testplots', printdate2};

text(.8, -.07, printdate3, 'units', 'normalized', 'fontangle','italic','fontname','times new roman','fontsize',10);

%   ----------------------------------------------------------------------
function f4 = regsubplots
%    ----------------------------------------------------------------------
%   fourth data set and set of sub-plots 
%   (from beta_test.m; for use with glmfit)

%   Create random variables

e1  = random('Normal', 0, 15, 50, 1 );
e2  = random('Normal', 0, 25, 50, 1 );
e  = random('Normal', 50, 75, 50, 1 );

I =  repmat(1, 50,1);
x1 = [1:1:50]' + e1;
x2 = [100:100:5000]' + e2;
X = [ x1 x2];

b0 = 0;
b1 = 5;
b2 = -5;

%   Create Regression Equation

y = b0*I + b1*x1 + b2*x2 + e;

%   Plot variables

f4=figure,
subplot(3,1,1);
plot(x1);
title('x1', 'fontweight', 'bold');
%   get axis number for supertitle placement below
h1 = gca;

subplot(3,1,2)
plot(x2)
title('x2', 'fontweight', 'bold')

subplot(3,1,3)
plot(e)
title('errors', 'fontweight', 'bold');
xlabel('observations');

%       insert labeling info into current axis (note units are normalized)
printdate2 = ['printed on: ',  datestr(now, 26),  '.'];
printdate3 = {'Testplots by AEG', printdate2};

text(-.05, -.34, printdate3, 'units', 'normalized', 'fontangle','italic','fontname','times new roman','fontsize',10);


%   supertitle
axes(h1)
text(.26, 1.3, 'Test Plot: Explanatory Variables and Error Term', 'units', 'normalized', 'fontangle', 'italic')

%   set figure window title (visible) and figure property tag (invisible)
tagtest4 = ['Test Plot: Regression Subplots'];    %Insert name on this line
set(gcf, 'Name', tagtest4, 'Tag', tagtest4);
%   set title and axes labels
% Title(tagtest4, 'fontweight', 'bold');   %Don't use here because "supertitle" necessary for subplots




%   ----------------------------------------------------------------------
function f5 = growthplot
%-------------------fifth example--------------------------
%   Adjusts position of axes to give more room; rotates graphics objects
%   (See solution 5375); Uses two axes to allow extensive text outside
%   the graph. See position reference at bottom of script.

% Generate some test data.  Assume that the X-axis represents time,
% y-axis is value. Equation is exponential (natural log) growth or decay.
% Noise is added (random component).
t = 0:12;
randn('state',sum(100*clock));  %resets random number generator with time
noise = randn([1, length(t)]);
y = 100*exp(0.01*t) + noise;

%   Descriptive String
str(1) = {'Plot of the function:'};
str(2) = {' y = A{\ite}^{\itr{\itt}} + \epsilon'};
str(3) = {'With the values:'};
str(3) = {' A = 100'};
str(4) = {' \itr = .01'};
str(5) = {' t = 0:12'};
str(6) = {' \epsilon = normal(0,1) noise'};
str(7) = {'For natural decay or '};
str(8) = {' growth, or compound '};
str(9) = {' interest calculations.'};

%   Create figure
f5 = figure;

%   Set up two axes
h1 = axes('Position',[0 0 1 1],'Visible','off');
h2 = axes('Position',[.35 .2 .61 .7]);


% Plot the data on one axes; write the descriptive string in another
axes(h2);
plot(t,y,'-', 'linewidth', 2);

set(gcf,'CurrentAxes',h1);  %equivalent to "axes(h1)"
text(.025,.6,str,'FontSize',12);

%---Labeling and Titling-----
%   set figure window title (visible), axis title (visible) and figure property tag (invisible)
tagtest5 = ['Test Plot: Two Axes, Growth'];    %Insert name on this line
set(gcf, 'Name', tagtest5, 'Tag', tagtest5);

%   set title and axes labels
axes(h2);
Title(tagtest5, 'fontweight', 'bold');
% xlabel('test');
% ylabel('test');

%   labeling info
printdate5{1} = ['Printed on: ',  datestr(now, 26),  '.'];
printdate5{2} = ['Testplots by Anderson Economic Group LLC.'];

%       insert labeling info into current axis (set as left axis)
axes(h1);
text(0.05, 0.05, printdate5, 'units', 'normalized', 'fontangle', 'italic');

%------Reset X-Tick and Rotate-----------------------------
% Set the X-Tick locations so that every other month is labeled.

Xt = 1:2:11;
Xl = [1 12];

axes(h2);
set(gca,'XTick',Xt,'XLim',Xl);

% Add the months as tick labels.
months = ['Jan';
         'Feb';
         'Mar';
         'Apr';
         'May';
         'Jun';
         'Jul';
         'Aug';
         'Sep';
         'Oct';
         'Nov';
         'Dec'];

ax = axis;    % Current axis limits
axis(axis);    % Fix the axis limits
Yl = ax(3:4);  % Y-axis limits

% Place the text labels (note: this is not the XTickLabel property.)
tl = text(Xt,Yl(1)*ones(1,length(Xt)),months(1:2:12,:));
set(tl,'HorizontalAlignment','right','VerticalAlignment','top', ...
     'Rotation',45);

% Remove the default labels
set(gca,'XTickLabel','')


%   -------X-axis Label Placement---------

xal = ['Months'];   %X-Axis Label text

% Get the Extent of each text object.  This
% loop is unavoidable.
for i = 1:length(tl)
  ext(i,:) = get(tl(i),'Extent');
end

% Determine the lowest point.  The X-label will be
% placed so that the top is aligned with this point.
LowYPoint = min(ext(:,2));

% Place the axis label at this point
XMidPoint = Xl(1)+abs(diff(Xl))/2;
tl = text(XMidPoint,LowYPoint, xal, ...
         'VerticalAlignment','top', ...
         'HorizontalAlignment','center');
     
     




%   ----------------------------------------------------------------------

function debug
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%               Debug sequence for children of plots
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if lasterr>''
    
    % Try this sequence when "Reference to non-existent field: XData" error occurs. 
    %   See if you can find multiple children, of which the selected child does
    %   not contain "XData." This method may work for other "missing" fields.
    %   See also "mat2svg_b.m".
    disp('---------error detected, starting debug sequence----------------------');
    axis_properties=get(gca)
    disp('Title, if any:');
    get(axis_properties.Title, 'String')
    disp('Handles to Children:');
    axis_properties.Children
    disp('Properties of first three children (check for XData and other "missing" data):');
    hh1 = axis_properties.Children(1);
    v1 = get(hh1)
    hh2 = axis_properties.Children(2);
    v2 = get(hh2)
    v3 = get(axis_properties.Children(3))  %more direct method; same result as first two.
    disp('Try to extract XData from first 3 children, if any:');
    try
        get(hh1, 'XData')
        disp('from child 1.')
        get(hh2, 'XData')
        disp('...from child 2.');
        get(axis_properties.Children(3), 'XData')
        disp('...from child 3.')
    catch
        try get(hh2, 'XData')
            disp('...from child 2.');
            get(axis_properties.Children(3), 'XData')
            disp('...from child 3.')
        catch
            get(axis_properties.Children(3), 'XData')
            disp('...from child 3.')
        end
    end
    disp('--------------end debug----------------------');
%   end if
end

%% Reference
%----------------------------------------------------------------------
function gotoreference
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%               Reference Section
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


% The Position Vector [From Help]
% MATLAB defines the axes Position property as a vector. 
% [left bottom width height]
% left and bottom define a point in the figure that locates the lower-left corner of the axes rectangle. 
% Width and height specify the dimensions the axes rectangle. 

%   PLA Notes: use normalized (the default) for units. There is also a
%   position property for figures, which places the figure window on the
%   screen.

%------------------------------------------------------------------------
%   Converting numbers and variables to strings, using "sprintf" command
%   example
k = 1.2;
weightdata = ['exponential weight: ',  sprintf('%0.5g',k)];
%   check to see that this variable is a string, and can be printed using "text" command.


%------------------------------------------------------------------------


% %   Calculate OLS Regression (below for reference; not used in test plot script)
% %       note GLMfit does not require entering a constant term
% 
% [B, dev, stats] = glmfit(X,y,'normal')
% 
% [yfit, dlo, dhi] = glmval(B,X,'identity',stats, 0.95)

%    ----------------------------------------------------------------------
