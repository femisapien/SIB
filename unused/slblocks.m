function blkStruct = slblocks
%SLBLOCKS Defines the block library for business economics, provided by AEG
%   edited PLA 2/3/2004;  August 23, 2004

%   Copyright (c) 2003, 2004 by Anderson Economic Group, LLC. All Rights Reserved.
%   For use only under license from AEG. 
%   Matlab and Simulink licensed by Mathworks, Inc.
%   $Revision: 2.0 $
%   $Date: 2004/08/23 $

% Name of the subsystem which will show up in the
% Simulink Blocksets and Toolboxes subsystem.
blkStruct.Name = sprintf('Business Economics\nModels');

% The function that will be called when
% the user double-clicks on this icon.
blkStruct.OpenFcn = '';

blkStruct.MaskInitialization = '';

% The argument to be set as the Mask Display for the subsystem.
% You may comment this line out if no specific mask is desired.
blkStruct.MaskDisplay = ['plot([1:.1:5],', ...
                         'sin(2*pi*[1:.1:5])./[1:.1:5]./[1:.1:5]);'];

% Define the library list for the Simulink Library browser.
% Return the name of the library model and the name for it
% These are Matlab structures, so use the format "Browser(n).Library
% and then "Browser(n).Name" to identify the file name (Library) and
% the screen name (Name).  The "n" is a number identifying the order in
% the structure.


Browser(1).Library = 'Economics';
Browser(1).Name    = 'Business Economics Toolbox';


blkStruct.Browser = Browser;
% End of slblocks