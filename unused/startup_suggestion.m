%   Suggested Startup file Template
%   PLA May 2003; part of the Business Economics Toolbox
%   (c) 2003, 2004 Anderson Economic Group LLC; for use by License Only


%   ----------General Instructions---------------------------
%
%   Put this in the $matlabroot/work directory, renamed "startup.m"
%   Customize the default directory, name, greeting, license, and other parameters.


%   default directory-------------
cd D:\models;


%   license info------------------

PLP = 'Insert PLP Here';
Access = 'Insert correct number here';
License = 'Insert correct number here';
Term = 'Insert correct number here';
license_info = struct('PLP', PLP, 'Access', Access, 'License', License, 'Term', Term);

%   simulink parameters (note: set default simulink parameters to reference these, as
%   described in Business Economics book.)

c = clock;
Tstart = c(1);
Tstep = 1;
Tstop = Tstart + 10;

%   session info
d = date;
line = '------------------------------------------------------';
greeting = 'Good day. God bless you, your family, and your work.';

S = struct('date', d, 'name', 'Insert Name Here');

%   Starting sequence--------------

ver;
disp(line);
S
disp('Structures "license_info" and session info "S" are in workspace.');
disp('Simulink parameters Tstart, Tstep, and Tstop are in workspace.');
disp(line);
disp(greeting);


%   clear unneeded items-----------
clear greeting d PLP Access License Term c;

%   default view------------------
%   (commented for direct opening; use at command line for Excel opening);

desktop;
