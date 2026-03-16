% Bogus Plots script
%   Creates plots to illustrate data distortion
%   (c) 2003, Anderson Economic Group LLC
%   part of business economics toolbox; use by license only
%   Revision 22 April 2003, PLA

%   Create underlying data
%   Two columns of data representing information on two groups


t3a = [ [2:0.8:5.2], 6, 7.5]'; %income
t = [1:1:length(t3a)];


t3b = [ [4:2:12], 15, 17]';     %sales

t3 = [t3a t3b];                 %both vectors



%   Create bogus plot
%   set figure window title (visible), axis title (visible) and figure property tag (invisible)
bogus1tag = ['Distortion: Displaying 1-D data as 3-D'];    %Insert name on this line

figure
set(gcf, 'Name', bogus1tag, 'Tag', bogus1tag);


bar3(t3);
title(bogus1tag, 'fontsize', 14, 'fontweight', 'bold');

%   With XTickLabel set (see below), legend is redundant
%   legend('income', 'sales');

% set perspective, azimuth and elevation to view (bogus) volume
set(gca, 'projection', 'perspective');
axis square;
az = -120;
el = 23;
view(az, el);

set(gca,'XTickLabel',{'Income', 'Sales'}, 'fontweight', 'bold');


%   Display Properly
figure

b1tag = ['Proper Display of Data'];    %Insert name on this line
set(gcf, 'Name', b1tag, 'Tag', b1tag);


subplot(2,1,1)
plot(t, t3a, 'r', 'linewidth', 2)
hold on;
plot(t, t3b,  'b--', 'linewidth', 2); hold off;
title(b1tag, 'fontweight', 'bold');
legend('income', 'sales');

subplot(2,1,2)
plot( t3a./t3b, '-.', 'linewidth', 2);   %note: element-by-element division
title('Profit Margin: Ratio of Income to Sales');

%   Calculate Tufte "Lie Factor"
%   printed, then measured dimensions with ruler
%   adjusted for perspective (assume viewer does this)
%   apparent sizes, width x height x depth
vol1 = 0.5*2.5*2;
vol2 = 0.5*15.5*2;
%   collect real and impressed data; scale to (t3a true) = 100
scale = t3a(end);
data = 100/scale* [t3a(end) t3b(end); vol1 vol2];

%   illustrate effects of distortion
figure
bar(data);
title('Distortion: Actual, and Visual Impression, of Data', 'fontweight', 'bold');
legend('income', 'sales');
set(gca,'XTickLabel',{'Actual Data, Last Year', 'Visual Impression, 3-D Bars'});

