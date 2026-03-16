% Time and distance cost calculator
%   Takes inputs: distance, cost per mile, avg. speed, reservation wage,
%   and number of round trips; returns with cost.
%   
%   Calling script file starts dialogue box; hit "OK" in dialogue box to
%   run. Default values for illustation purposes are already entered.
%   (c) 2003-2005 Anderson Economic Group; http://www.andersoneconomicgroup.com
%   Part of Business Economics Toolbox; May be used under license only.
%   Reference: Anderson, Business Economics and Finance, CRC Press, 2004



format bank;
echo off;

line=('-------------------------------------------------');
disp(line);

%   Input dialogue--Note prompts and default values are entered into a cell array

%   Create cell arrays and define dialogue box--four variables
prompt={'Enter one-way distance in miles as actually driven:', ...
        'Enter the cost per mile of driving, as a decimal /n(e.g. .54 for 54 cents per mile):'...
        'Enter the average speed (in miles per hour)/n including all delays and stops:',...
        'Enter reservation wage, after tax, in dollars:', ...
        'Enter number of round trips in next year'};
%   Default values
def={'10','.54','30','20.00', '7'};
%   Title on Box
dlgTitle='Inputs for Time, Distance, and Cost Function';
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
   
m =  str2num( answer{1} );
c =  str2num( answer{2} ); 
s =  str2num( answer{3} );
w =  str2num( answer{4} );
n =  str2num( answer{5} );


% echo on;

%   miles per trip, one-way
m 
%   Direct cost per mile of driving
c
%   speed in average miles per hour (time includes stops, getting into and
%   out of car)
s 
%   reservation wage per hour, after tax
w 
%   Number of round trips
n

disp(line);

%   Direct costs
direct_costs = n*2*c;
%   Time costs
time_costs = n*2 * (m/s) * w;

%   total costs
cost  = direct_costs + time_costs;

echo on;
disp(direct_costs);
disp(time_costs);
disp(cost);
disp(line);

%end

