function yhat = gravity(coeff, X)
%   Retail Gravity Model function; may be called as "@gravity".
%       yhat = gravity(coeff, X)
%   This function implements a model of the form: Sales = B1 * (1/R^K)
%   where R = Distance input, S = Sales output, and X is [R S].
%   COEFF is a 1x2 vector defining values for B1 and K.
%   B1 and K are the coefficients to be estimated using FMINSEARCH or
%   NLINFIT, or other optimization function.
%
%   Edited 27 Sept 2003 PLA; original concept by IKC.
%   (c) 2003 Anderson Economic Group; http://www.andersoneconomicgroup.com
%   Part of Business Economics Toolbox; May be used under license only.
%   Reference: Anderson, Business Economics and Finance, CRC Press, 2004
%
%----Matlab references
% For more on gravity modeling, see GMEVAL.
% For more on optimization, see FMINSEARCH, OPTIMSET.
% For more on functions, see INLINE, FEVAL.
%----Topic references 
%   Anderson, Business Economics and Finance, CRC Press, 2004
%   Foundational sources:  Sir Isaac Newton theory of gravity (1600?)
%   "Reilly's Law" from William J. Reilly under the title The Law of Retail Gravitation
%   (New York: Knickerbocker Press, 1931).    
%   Inspired by the formula for gravity, Reilly proposed that a similar formula could be used to calculate 
%   the point at which customers will be drawn to one or another of two competing centers.


%   check for data; use default values as needed
if nargin<1,
    error('Missing input vector of sales data');
end

if nargin<2,
    coeff = [1 1.2];
    display('Using default starting estimates of b1 and k.');
end

%   Equation


b1 = coeff(1);
k  = coeff(2);

%   Use first column of data matrix as distance
d = X(:,1);

yhat = b1*(1./d.^k); % gravity model equation



%--------Coefficient--Use for Debug Only-------------------
%   Will print multiple times when using
%   nlinfit or other optimization routines
% 
% display('Coefficients Used in Gravity.m:   ');
% coeff_mess = {['scale: ', num2str(b1)], ['decay: ', num2str(k)]};
% display(coeff_mess);

% data = struct('distance', d_ij, 'eq_distance', d_xj, 'p_i', p_i, 'p_j', p_j, 'formula', formula);
% assignin('base', 'data', data);


% ---------Plotting---------------For debug use only-------
%
%   Note: do not use plotting when function called by "nlinfit" or other
%   minimization routines, otherwise a huge number of plots will arrise!
%
% co_info = ['Source: Anderson Economic Group, LLC'];
% date_info = ['Date Generated: ', datestr(now, 1)];
% 
% figure,
% plot(yhat,'*');
% % hold on;
% % sortR=sort(R');
% % plot(sortR,Estimates(1) * (1./sortR.^Estimates(2)),'r');
% title('Predicted Sales');
% text(0.6,0.6, coeff_mess, 'Units', 'normalized');
% text(0.6,0.4, 'using gravity.m function', 'Units', 'normalized');
% 
% text(-0.1, -0.1, 'FOR DEBUG USE ONLY', 'Units', 'normalized');
% text(0.6, -0.1, date_info, 'Units', 'normalized');
%   ----------------------------------------------------------







