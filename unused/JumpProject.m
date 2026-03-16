function inforisky = JumpProject(growth, discount, lambda, x0, T, plotflag)
%   A function to simulate "jump" processes, subject to Poission risk.
%
%   Examples:
%       data1 = JumpProject(.03, .05, 1/100, 100)
%       data2 = JumpProject(.03, .05, 5/100, 100, 100, 1)
%
%   References: Dixit & Pindyck, Investment Under Uncertainty (1994)
%   Chapter 3; Anderson, Business Economics and Finance (2004)
%
%   See also: TrendProject, ItoProject, PoissonDemo
%
%   (c) 2003, 2004 Anderson Economic Group LLC
%   Part of Business Economics Toolbox; for use by license only.
%   Reference: Business Economics and Finance, by Patrick L. Anderson
%   CRC Press, 2004. http://www.crcpress.com. 
% 
%   net present values calculated from:
%   T total number of time intervals
%   t time index
%   g growth rate
%   d discount rate
%   x0 initial amount
%   lambda parameter for Poisson Distribution (mean arrival rate)

% R14 Prerelease Check, Dan Li 17 May
% Line 143 Legend order switched.
%   PLA 23 Aug 2004; edit input assumptions.



%%   I.A. check arguments; insert defaults

if nargin == 0,
    T = 100;
    growth = .04;
    discount = .08;
    x0 = 100;
    
    lambda = 1/100;
    
    plotflag = 1;

    disp('... using default arguments.');
elseif nargin <4,
    error('Not enough input arguments.');
elseif nargin ==4,
    disp('... using user-specified parameters.');
    T = 100;            %default length
    
    plotflag = 1;       %plot flag is positive
elseif nargin >6,
    error('Too many input arguments.');
end

if x0 < 0 | T<1;
    warning('Starting point less than zero or Time length less than one.');
end

%%   I.B Standard Variables
t = 1:1:T;
x = t;
g = growth;
d = discount;

%%   II. NPV Under Certainty
% 
cf = x0* (1+g).^t; 
disc = (1+d).^t;


npv = sum(cf./disc);
npv_anal = x0*(1+g)/(d-g);
% 
% % disp('  x0      g       d      calc npv  analytical npv');
% % 
% % disp([x0   g    d    npv  npv_anal]);
% 
% info = mmv2struct(T, x0,g, d, npv,  npv_anal);
% info


%%   III. NPV Under Uncertainty: Poisson Process
%   A. Graphing; See PoissonDemo, case 6

y6 = poissrnd(lambda, 1, T);

figure
subplot(2,1,1)
plot(x,y6,'g+')
title(['Random Poisson Numbers, lambda = ', num2str(lambda)]);
xlabel('Trials');
ylabel('Values');
y6cum = cumsum(y6);
subplot(2,1,2)
plot(x,y6cum,'g')
title(['Cumulative Sum of Poisson Numbers, lambda = ', num2str(lambda)]);

clear x y6 lambda;  %not used in NPV calcs

%   B. Now use Poisson Process to calculate NPV of sum; subject to termination
%   risk.


npvMC = zeros(10,2);    %fit to number of trials
%   monte carlo trials; use certainty cash flows and discount rate vector as base
for i = 1:100
    
%     x = 1:T;
    lambda = 1/T;
    poissnums = poissrnd(lambda, 1, T);
    cumpnums = min(1, cumsum(poissnums));  %maximum one time loss
    
    %Note: from above: cf = x0* (1+g).^t; 
    cfrisky = (1-cumpnums).*cf;
    
    %Note: from above: disc = (1+d).^t;
    npvrisky = sum(cfrisky./disc);
    npvrisky_anal = x0*(1+g)/(d-g+lambda);
    
    label = ['Poisson Risk Cash Flow, Trial ', num2str(i)];
    
    
    %   save data for plotting
    npvMC(i, 1)     = npvrisky;
    npvMC(i, 2)   = npvrisky_anal;
    
    inforisky = mmv2struct(label, lambda, T, x0, g, d, npvrisky,  npvrisky_anal);
    inforisky;
    
    
end

%%   IV Compare Monte Carlo Trials with Formula NPV Graphically

if plotflag==0
    % do not plot
else
    
    figure
    bar(npvMC(:,1) ); hold on
    plot(npvMC(:,2), 'r', 'linewidth', 2); hold off
    legend('NPV of Random Trials','Expectation of NPV')
    xlabel('trial');
    ylabel('Net Present Value');
    titlestring='Monte Carlo Test: Cash Flow Under Risk & Expectation';
    title(titlestring, 'fontweight', 'bold');
    set(gcf, 'name', titlestring, 'tag', titlestring);
    
    figure
    hist(npvMC(:,1) ); 
    % hold on
    % plot(npvMC(:,2), 'r', 'linewidth', 2); hold off
    xlabel('Calculated NPV');
    ylabel('Number of Random Trials in Each NPV Range');
    titlestring='Monte Carlo Test: Cash Flow Under Risk & Expectation';
    title(titlestring, 'fontweight', 'bold');
    set(gcf, 'name', titlestring, 'tag', titlestring);
    
end

%%   V. Summarize (Can suppress output here)
line = '-----------------------------';
disp(line);
% disp('Monte Carlo results, NPV Actual and Expectation:');
% disp(['Actual        ',   'Expectation']);
% disp(npvMC);

disp('Range of Calculated NPV of Randomly-Generated Series, Compared with Expectation:')
npvRiskyHigh = max(npvMC)
npvRiskyLow  = min(npvMC)
npvRiskyMean = mean(npvMC)

inforisky.npvRiskyHigh = max(npvMC);
inforisky.npvRiskyLow  = min(npvMC);
inforisky.npvRiskyMean = mean(npvMC);


disp('Calculated NPV of Perpetual Series (no risk):')
disp(npv);

%   verify analytical formula
disp('Expectation of NPV of Series, with Risk:')
npvr1 = x0*(1+g)/(d-g+lambda);
disp(npvr1);

disp(line);
disp(line);
%   end
