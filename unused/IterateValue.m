function [mv, eq, data] = IterateValue(NCFF, BookValue, Debt, g, k, r, plotflag)
%   Iterative Market Value Function, 
%   Using Net Cash Flow to Firm Method, Gordon Growth model, with
%   iterative weighting of firm's capital structure. 
%   Can be used to estimate market value of firms with steadily growing, positive
%   earnings; stable capital structure; and known costs of equity and debt.
%
%   NCFF =  this period's net cash flow to firm
%           (often: income + dep & amort + net interest expense - net capex)
%      Note that proper Gordon Growth model uses forecasted (next period)
%      cash flow for numerator, so (1+g)*NCFF_0 is used in the market value calculation.
%   BookValue = Accounting ("book") value of firm (Assets), or analyst's guess
%   Debt =  Market Value of Outstanding Debt (often face value for solvent firms)
%   g =     growth rate of future net cash flow (ncff), annual basis (as decimal)
%   k =     cost of equity, annual basis (as decimal)
%   r =     cost of debt (weighted by type of debt), annual basis (decimal)
%       Note that, for corporations (taxed at entity level), this should be
%       after-tax cost of debt [typically (1-t)*r].
%
%   plotflag = optional parameter that suppresses plots of iterations on
%   equity and market value estimates, if plotflag = 'noplot' or 0.
%
%   Outputs:    mv is estimate of market value of firm; 
%               eq is estimate of market value of equity; 
%               data is a structure containing assumptions and additional information.
%
%   Examples: [mv,eq, data] = IterateValue(100000, 200000, 20000, .05, .17, .06)
%            [mv2,eq2, data2] = IterateValue(1000000, 5000000, 20000, .02, .15, .04, 'noplot')




%   PLA and IKG, 26 Jan 2004; 2 Feb 2004; 5 March 2004
%   (c) 2004, Anderson Economic Group LLC;
%   http://www.andersoneconomicgroup.com
%   May be used under license only.
%   Reference: Anderson, Business Economics and Finance (CRC, 2004) ch. 11.
%   chapter 10. See also Abrams, Quantitative Business Valuation, (Irwin, 2001) ch. 4.

%   AEG Notes:
%   see also P:/models/finance/FCFFvFCFE.xls; abrams ch 4


%   Collect Information

if nargin == 0;
    
    BookValue = 1000000;
    NCFF =  145375 ;
    Debt = 600000;
    
    %   Cost of Capital and Growth parameters
    g = .06;    %growth rate    
    
    k = .17;    %cost of equity
    
    r = .06;    %cost of debt, after taxes
    
    disp('...Using default values...');
elseif k <= 0 | r <= 0 | g<=0 | k <= g | NCFF < 0
    error('Negative factors, or growth rate smaller than discount rate.');
    
elseif NCFF/BookValue < .001 | NCFF/BookValue >50
    warning('Very low or very high earnings. Results may be unreliable.');
    
elseif k >= .5 | r >= .5 | g >= .25 | k  <= g +.03
    warning('Unusual factor inputs. Check magnitudes.');
end

if nargin <=6
    plotflag = 1
end

%   Iteration of value
%   MV, EQ are iterations; I is index of iterations

[MV, EQ, I] = Iterate(NCFF, BookValue, Debt, g, k, r);


mv = MV(end);
eq = EQ(end);

%   Plot data---------------------------------------------
if strcmp(plotflag , 'noplot') | plotflag ==0
    disp('plotting suppressed.')
else
plotdata(I, EQ, MV);

end

%   Collect data and Display-----------------------------------

%   Collect data
data = CollectData(NCFF, BookValue, Debt, g, k, r, MV, EQ, I, mv, eq);

% disp(data);


%-----------------------------------------------------------------------
%                       Functions                                      %
%-----------------------------------------------------------------------

function [MV, EQ, I] = Iterate(NCFF, BookValue, Debt, g, k, r)

%   Initial guesses
MV(1) = BookValue;
Equity(1) = MV(1) - Debt;



%   iterate

inc(1) = 0;
for i=2:20;
    
    kshare = Equity(i-1)/MV(i-1);
    dshare = Debt/MV(i-1);
    
    wacc = k*kshare + r*dshare;             %should this be (1-t)*r?
    MV(i) =   ( NCFF*(1+g) )/(wacc - g);    %Proper GG numerator is next year's cash flow [ (1+g)*ncff_current ].
    
    Equity(i) = MV(i) - Debt;
    
    %counter
    I(i) = i;
    
    %increments
   
    inc(i) = MV(i) - MV(i-1);
    
end

%   Check for convergence
if inc(end)/MV(end) > .02
    warning('Estimates may not have converged. Use with Caution!');
end

%   Change to column vectors
MV = MV';
EQ = Equity';
I = I';

%-------------------------------------------------------------------
function plotdata(I, EQ, MV)


%   Plotting

figure

subplot(2,1,1);
plot(I, MV, 'b', 'linewidth', 2);
legend('Iterative Calculations, Market Value of Firm');
title('Estimate of Market Value of Firm');

subplot(2,1,2);
plot(I, EQ, 'r-.', 'linewidth', 2);
legend('Iterative Calculations for Market Value of Equity');



%-------------------------------------------------------------------
function data = CollectData(NCFF, BookValue, Debt, g, k, r, MV, EQ, I, mv, eq)

data.date = datestr(now, 26);
data.ncff = NCFF;
% data.ncfe = ncfe
data.book = BookValue;
data.debt = Debt;

data.g = g;
data.k = k;
data.r = r;
data.note = ['Using capitalization of net cash to firm, GG model.'];

data.mv = mv;
data.mvequity = eq;

%-------------------------------------------------------------------
