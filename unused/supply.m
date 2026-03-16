function [q, sched] = supply(price, elasticity_param, min_price);
%   This supply function provides quantity produced, given 
%   information on: price, price elasticity of demand, 
%   and minimum price for production to start.
%   The supply curve is plotted; "sched" structure contains supply
%   schedule and other information.
%   Uses an inverse supply function of nearly constant elasticity:
%     price = quantity.^elasticity + min_price;
%   Example:
%     [q, sched] = supply(25, 1.2, 10);
%   
%     Normally, 0 < elasticity < 2 ; 0 < price < 100;
%               0 =< min_price =< price;
%
%   PLA, 27 May 2003
%   Business Economics Toolbox, (c) 2003, 2004 Anderson Economic Group
%   For use under license only. Reference: "Business Economics and
%   Finance," by Patrick L. Anderson, CRC Press, 2004.

%---------check data---------------------------
if nargin < 3
    disp('using default parameters.')
    price = 25;
    elasticity_param = 1.2;
    min_price = 10;
end

if elasticity_param < 0
    warning('Price elasticity of supply is negative. This parameter is normally positive.');
elseif elasticity_param > 2
    warning('Price elasticity very high. May yield unusual results with high price input.');
end

if (price * min_price) < 0
    error('Cannot have negative prices.')
elseif price < 1
    disp('...rescaling price by multiplying by 100.')
    price = price*100;
elseif price < min_price
    disp('Price below minimum necessary for production.')
end

%---------main program-------------------------

%   create supply schedule and graph it
yy = drawsupply(elasticity_param, min_price);

%   calculate (q,p) pair at selected interval
q = find_quantity(yy, price, min_price);

p = price;

%   calculate arc elasticities at each interval; plot it with schedule
elast = check_elast(yy, elasticity_param);

%   save data and notes
notes = {['q and p are price and quantity pairs, yy is (q, p) supply schedule.'], ...
         ['elasticity_param is defined parameter, elast is calculated arc elasticities'],...
         ['Reference: Anderson, Business Economics Using Matlab, CRC Press, 2003']};

sched = struct('p', p, 'q', q, 'elasticity', elasticity_param, 'elast', elast, 'min_price', min_price, ...
    'yy', yy, 'notes', notes);


%-------------------------------------------------------------------------
%   Functions
%-------------------------------------------------------------------------
function price = supply_inverse(quantity, elasticity_param, min_price);
%   quadratic form--if m is 2; straight line if m is 1.


p1 = quantity.^elasticity_param + min_price;
price = max(p1, 0);     %inequality not necessary if q is always positive

%------------------------------------------------------------------------
function yy = drawsupply(elasticity_param, min_price);
%   create (q,p) pairs for each row of supply schedule matrix.

Q = [1:50]';
P = supply_inverse(Q, elasticity_param, min_price);
yy = [Q P];


%   ---------plot for drawsupply-----
figure,
plot( yy(:,1), yy(:,2), 'r-.', 'linewidth', 2);     %Marshall convention: price is on y-axis
title('Supply Schedule', 'fontweight', 'bold');
% elasticity_message = {['Elasticity is close to: ' , num2str(elasticity_param), '.'], ...
%         ['For most of range.']};      %reserved for additional message
% text(0.1, 0.6, elasticity_message, 'units', 'normalized');
xlabel('quantity');
ylabel('price');

disp('... plotting supply schedule.')


%-------------------------------------------------------------
function q = find_quantity(yy, price, min_price);

%find first q,p pair where price is equal or greater to initial argument
if price >= min_price
    [i j] = find(yy(:, 2)>=price);   
    
    %   use to select pair in yy
    q = yy(i(1), 1);
else
    q = 0;
end
%-------------------------------------------------------------
function elast = check_elast(yy, elasticity_param);
%   note: calculates arc elasticities (actual changes per interval) not
%   instantaneous "point" elasticities.

[fx fy] = gradient(yy);  % gradient function gets differences in both directions; yy is matrix of (q,p) pairs in each row.

fy;                      % fy is d(yy)/dy, where dy is assumed to be one. Each row of the vector is calculated separately.
% whos;
prop_change = fy./yy;    %proportional change; compare with TICK2RET.m where return is difference divided by base amount;

elast = prop_change(:,1)./prop_change(:,2);%proportional change in quantity (first column)
%                                           %divided by proportional change in
%                                           %price (second column)


%---------graphically compare arc elasticities with supply schedule----------
figure,
subplot(2,1,1);
plot( yy(:,1), yy(:,2), 'r-.');     %Marshall convention: price is on y-axis
title('Supply Schedule', 'fontweight', 'bold');
elasticity_message = {['Elasticity is close to: ' , num2str(elasticity_param), '.'], ...
        ['For most of range.']};      %reserved for additional message
text(0.1, 0.6, elasticity_message, 'units', 'normalized', 'fontangle', 'italic');
% xlabel('quantity');
ylabel('price');


subplot(2,1,2);
plot( yy(:,1), elast, 'm-');        %Marshall convention: price is on y-axis
Ylim = ([-5 5]); hold on;
plot( yy(:,1), elasticity_param, 'c.'); hold off;

title('Arc Elasticity of Schedule', 'fontweight', 'bold');

xlabel('quantity');
ylabel('price elasticity of supply');

%   --------------end-----------------------------------
