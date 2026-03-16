function mat2svg(h,filename)
%MAT2SVG Converts matlab plot into SVG format
% MAT2SVG(AXIS_HANDLE) writes SVG output file to ...\work\matlab.svg
% MAT2SVG(AXIS_HANDLE,FILENAME) with optional write location, filename

% Ian Clemens Anderson Economic Group 10/25/00

% turn echo off or it will mess with SVG code
echo off;

% svgtest -- 
x = rand(20,1);
y = rand(20,1);

%svgplot(x,y,45,'blue')
%svgplot(x,y,1.414,'red','.',[])
svgplot(x,y,45,'rgb(255,204,0)','s',':')

% Set all relevant Figure and Axis properties to the correct settings
set(h,'units','pixels');

% Get all relevant Figure and Axis properties
axis_properties=get(h);
line_properties(1)=get(axis_properties.Children(1)); % Assumes 1st child is the plot
title_properties=get(axis_properties.Title);
xlabel_properties=get(axis_properties.XLabel);
ylabel_properties=get(axis_properties.YLabel);

% Axis properties
[axis_w_px]=round(axis_properties.Position(3)); % Width in pixels
[axis_h_px]=round(axis_properties.Position(4)); % Height in pixels
[axis_w]= diff(axis_properties.XLim);    % Width in data units
[axis_h]=-diff(axis_properties.YLim);    % Height in data units 
% (-1) necessary for SVG measures (0,0) point at top left, while Matlab measures at bottom left.

% Use diary command to "record" SVG commands
if nargin==1,
 % open file with identifier
 fid=fopen([matlabroot '\work\matlab.svg'],'w');
else
 fid=fopen(filename,'w');
end

try
 % Scale factors: scaling the viewable window pixels
 scale_x=1.2;
 scale_y=1.2;
 d_x=round(.5*(scale_x-1)*axis_w_px); % viewable x buffer
 d_y=round(.5*(scale_y-1)*axis_h_px); % viewable y buffer

 % Begin writing XML using the disp function
 fprintf(fid,'<?xml version="1.0" encoding="iso-8859-1"?>\n');
 fprintf(fid,'<!DOCTYPE svg PUBLIC "-//W3C//DTD SVG 20000303 Stylable//EN" "http://www.w3.org/TR/2000/03/WD-SVG-20000303/DTD/svg-20000303-stylable.dtd" [\n');
 fprintf(fid,'	<!ENTITY ytickstyle "text-anchor:end;font-size:8;">\n');
 fprintf(fid,'	<!ENTITY xtickstyle "text-anchor:middle;font-size:8;">\n');
 fprintf(fid,' ]>\n');

 % Determine viewable and write to XML
 fprintf(fid,'<svg xml:space="preserve" width="%dpx" height="%dpx">\n', ...
	round(axis_w_px*scale_x), round(axis_h_px*scale_y));

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% AXIS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 fprintf(fid,'<rect id="axis" style="fill:white;stroke:black;stroke-width:.2;" x="%d" y="%d" width="%d" height="%d"/>\n', ...
	round(d_x),round(d_y),round(axis_w_px),round(axis_h_px));
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% TITLE %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 [title_x title_y]=dat2pix( title_properties.Extent(1),title_properties.Extent(2), ...
	axis_properties);
 fprintf(fid,'<text id="title" style="alignment-baseline:text-bottom;stroke:none;fontsize:%d" x="%d" y="%d">\n', ...
	title_properties.FontSize,title_x+d_x,title_y+d_y);
 fprintf(fid,'%s</text>\n',title_properties.String);
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% XLABEL %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 [label_x label_y]=dat2pix( xlabel_properties.Extent(1),xlabel_properties.Extent(2), ...
	axis_properties);
 fprintf(fid,'<text id="xlabel" style="alignment-baseline:text-bottom;stroke:none;fontsize:%d" x="%d" y="%d">\n', ...
	xlabel_properties.FontSize,round(label_x+d_x),round(label_y+d_y*.6)); 
 fprintf(fid,'%s</text>\n',xlabel_properties.String);
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% YLABEL %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 [label_x label_y]=dat2pix( ylabel_properties.Extent(1),ylabel_properties.Extent(2), ...
	axis_properties);
 fprintf(fid,'<defs>\n');
 fprintf(fid,'	<path id="text_path"\n');
 fprintf(fid,'		d="M %d %d L %d %d"/>\n', ...
	round(label_x+d_x*1.6),round(label_y+d_y*2),round(label_x+d_x*1.6),round(label_y-d_y*2)); 
 fprintf(fid,'</defs>\n');
 fprintf(fid,'<text id="ylabel" style="alignment-baseline:top;stroke:none;text-anchor:middle;fontsize:%d;">\n', ...
	ylabel_properties.FontSize);
 fprintf(fid,'	<textPath xlink:href="#text_path">%s\n',ylabel_properties.String);
 fprintf(fid,'	</textPath>\n');
 fprintf(fid,'</text>\n');
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 % %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Y-TICKS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Tick placement in pixels (remember to add d_x & d_y)
 [ytick_x ytick_y]=dat2pix( repmat(axis_properties.XLim(1),1,length(axis_properties.YTick)), ...
	axis_properties.YTick,axis_properties);
 % Add offsets d_x & d_y
 ytick_x=ytick_x+d_x; ytick_y=ytick_y+d_y;

 fprintf(fid,'<g id="Yticks" style="fill:black;" >\n');
 for i=1:length(axis_properties.YTick),
	fprintf(fid,'	<path d="M %d %d L %d %d"/>\n', ...
			ytick_x(i)-2,ytick_y(i),ytick_x(i)+2,ytick_y(i));
	fprintf(fid,'	<text style="&ytickstyle;" x="%d" y="%d">%s</text>\n', ...
			ytick_x(i)-4, ytick_y(i),axis_properties.YTickLabel(i,:));
 end
 fprintf(fid,'</g>\n');
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% X-TICKS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Tick placement in pixels (remember to add d_x & d_y)
 [xtick_x xtick_y]=dat2pix( axis_properties.XTick, ...
	repmat(axis_properties.YLim(1),1,length(axis_properties.XTick)),axis_properties);
 % Add offsets d_x & d_y
 xtick_x=xtick_x+d_x; xtick_y=xtick_y+d_y;

 fprintf(fid,'<g id="Xticks" style="fill:black;" >\n');
 for i=1:length(axis_properties.XTick),
	fprintf(fid,'	<path d="M %d %d L %d %d"/>\n', ...
			xtick_x(i),xtick_y(i)-2,xtick_x(i),xtick_y(i)+2);
	fprintf(fid,'	<text style="&xtickstyle;" x="%d" y="%d">%s</text>\n', ...
			xtick_x(i),xtick_y(i)+10,axis_properties.XTickLabel(i,:));
 end
 fprintf(fid,'%s\n','</g>');
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PLOT %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 % Get x,y vector of plot data
 [xdata]=line_properties(1).XData;
 [ydata]=line_properties(1).YData;

 % Convert plot data vector to a pixel string
 [x_px, y_px]=dat2pix(xdata,ydata,axis_properties);
 datastring=[' ' int2str(x_px(1)+d_x) ' ' int2str(y_px(1)+d_y)];
 for i=2:length(xdata),
	temp=[' L ' int2str(x_px(i)+d_x) ' ' int2str(y_px(i)+d_y)];
	datastring=strcat(datastring,temp);
 end

 % Write plot data (in pixels) to XML
 fprintf(fid,'<path id="fill data" style="fill:RGB(214,214,214);" d="M %d %d L %s %d %d"/>\n', ...
	round(x_px(1)+d_x),round(axis_h_px+d_y),datastring,round(x_px(end)+d_x),round(axis_h_px+d_y));
 fprintf(fid,'<path id="plot data" style="fill:none;stroke:blue;" d="M %s"/>\n',datastring); 
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% AEG %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 fprintf(fid,'<text id="AEG logo" style="fill:red;text-anchor:end;font-size:8;" x="%d" y="%d" xlink:href="http://www.aeg1.com">%s</text>\n', ...
		round(axis_w_px*scale_x),round(axis_h_px*scale_y-3),'Copyright 2000  Anderson Economic Group');
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% Created on ... %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
 %fprintf(fid,'<text id="AEG logo" style="fill:red;text-anchor:end;font-size:8;" x="%d" y="%d" xlink:href="http://www.aeg1.com">%s</text>\n', ...
 %		round(axis_w_px*scale_x),round(axis_h_px*scale_y-3),'Created on',date,time);
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

 % End XML
 fprintf(fid,'</svg>\n');
 fclose(fid);
catch % if error before closing out fid
 fclose(fid);
 error('something is wrong');
end

function [px_x, px_y]=dat2pix(dat_x,dat_y,axis_properties)
% Data to pixel conversion sub-function

[axis_w_px]=axis_properties.Position(3); % Width in pixels of axis window
[axis_h_px]=axis_properties.Position(4); % Height in pixels of axis window
[axis_w]=diff(axis_properties.XLim); % X-axis width of plot area
[axis_h]=-diff(axis_properties.YLim); % Y-axis width of plot area

% conversion factors: data units -> pixels
M_x=axis_w_px/axis_w; % m = slope
M_y=axis_h_px/axis_h;
B_x=-axis_properties.XLim(1)*M_x; % b = intercept
B_y=-axis_properties.YLim(2)*M_y;

% Output
px_x=round(M_x.*dat_x + B_x);
px_y=round(M_y.*dat_y + B_y);