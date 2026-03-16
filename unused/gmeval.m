function [beta, gdata] = gmeval(X, coeff_guess)
%GMEVAL Fits the gravity model function sales = f(d) where d=distance, 
%   using nonlinear least squares. The gravity model is specified by 
%   the function gravity.m.
%   [beta, gdata] = gmeval(X, coeff_guess)
% 
%   Uses nonlinear least squares (NLINFIT) from statistics toolbox;
%   GRAVITY from Business Economics Toolbox.
%
%   Matrix "X" must have: column one contain distance data, and column two
%   contain sales data. 
%   "coeff_guess" is a two-item vector containing 
%   guesses for the scale ("beta0") and decay ("k") parameters.
%   A default will be used if not entered.
%   Structure "gdata" summarizes data: coefficient estimates and errors, input data,
%   estimated data (yhat), residuals, and Jacobian from nonlinear fit.
%   
%   Example:
%   coeff_guess = [1 1.2];
%   [beta, gdata] = gmeval(X, coeff_guess)
%
%   Created PLA 7 Nov 2002; edited 23 May 2003, 27 Sept 2003
%   (c) 2003 Anderson Economic Group; http://www.andersoneconomicgroup.com
%   Part of Business Economics Toolbox; May be used under license only.
%   Reference: Anderson, Business Economics and Finance, CRC Press, 2004

% For more on gravity modeling, see GMEVAL, GRAVITY
% For more on optimization, see FMINSEARCH, OPTIMSET, or NLINFIT
% For more on functions, see INLINE, FEVAL
%   See Matlab Solution Number: 10652 for more information on minimization.


%   -------initial data check-------------------
line = ['--------------------------------------------'];
display(line);
display('---... evaluating using gmeval command...---');
% whos;

if nargin<1,
    error('Missing input vector of sales data');
end

if nargin<2,
       coeff_guess = [1 1.2];      %See also below
       display('Using default starting estimates of b1 and k.');
elseif nargin==2,
    if size(coeff_guess) ==2;
       disp('using user-defined initial parameter estimates.');
    else coeff_guess = [1 1.2],
       display('Using default starting estimates of b1 and k.');
    end
end

if size(X,1) < 4    %number of rows
    error('Need at least four observations');
elseif size(X,2)<2     %number of columns
    error('Need two columns of data: distance, and sales');
end


%   ---------------sort in ascending order of distance---------------

Xsort = sortrows(X);

%   ---------------select variables from data matrix-----------------


distance = Xsort(:,1);
sales = Xsort(:,2);

%   produces beta [2x1] vector of estimated parameters, residuals r, jacobian; 
[beta,r,J] = nlinfit(distance, sales, @gravity, coeff_guess);

%   confidence interval for beta
beta_ci = nlparci(beta,r,J);

%   predicted values and deltas (half-confidence intervals; yhat +/- delta
%   is a 95% confidence interval)
[yhat,delta] = nlpredci(@gravity,distance,beta,r,J);


%  ---------------Create Data Structure, Message to Workspace------
coeff_mess = {['Estimated Parameters']; ...
        ['Scale: ' num2str(beta(1))]; ['Decay: ', num2str(beta(2))];...
        ['using gmeval.m function']};
co_info = ['Source: Anderson Economic Group'];
date_info = ['Date Generated: ', datestr(now, 1)];

display('Coefficients Used in Gravity.m:   ');
display(coeff_mess);

gdata = struct('distance', distance, 'sales', sales, 'yhat', yhat, ...
    'beta', beta, 'beta_ci', beta_ci, 'J_matrix', J, 'resid', r, 'delta_yhat', delta);

% assignin('base', 'g_data', g_data);

display(line);

% -----Plotting; To check the fit---------------------

%   Jacobian first--may be commented out
% figure
% plot(J(:,1)); hold on; plot(J(:,2));
% 
% titlestring = ['Jacobian Matrix from Nonlinear Fit'];
% set(gcf, 'name', titlestring);
% title(titlestring, 'fontweight', 'bold');
% clear titlestring;




%   Plot of data and fitted line; 
%   Note importance of "figure" command; without it other scripts could
%   call this function, add "title" line after it, and change title.
%   Plotting pre-sorted data.

% figure,
plot(distance,sales,'*');
hold on;
plot(distance, yhat ,'r');
hold off;

orient landscape;

text(0.6,0.6, coeff_mess, 'Units', 'normalized');
% text(0.6,0.4, '--placeholder--', 'Units', 'normalized');

text(-0.1, -0.1, co_info, 'Units', 'normalized');
text(0.6, -0.1, date_info, 'Units', 'normalized');

titlestring = ['Fitted Line and Data, Gravity Model'];
set(gcf, 'name', titlestring);
title(titlestring, 'fontweight', 'bold');
clear titlestring;

%   End---------------------------------------------------
