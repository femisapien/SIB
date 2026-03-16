function data = ItoProject(method, drift, sigma, x0, T, plotflag)
%   
%   A function to simulate certain Ito processes, including Brownian motion,
%     Brownian motion with drift, and Geometric Brownian motion.
%   Arguments: method (see below), drift parameter (1.0 is no drift),
%     variance (standard deviation sigma), also known as "diffusion".
%   Optional: initial starting point x0; length of process T; and 
%     plotflag, which if zero suppresses the figure containing the process
%     plot.
%   Methods: 'simple', 'drift', or 'geometric':
%     Simple Brownian motion (Weiner process) z, with increment dz
%       dz = eta_t*sqrt(dt); where eta is Normal(0,1).
%     Brownian motion with Drift rate alpha, and standard deviation sigma
%       dx = alpha*dt + sigma*dz
%     Geometric Brownian motion, produces lognormal returns:
%       dx = alpha*x*dt + sigma*x*dz
%       x has a constant drift rate alpha, and constant variance sigma^2.
%
%   Examples:
%       data1 = ItoProject('simple', 0, 1)
%       data2 = ItoProject('drift', 0.2/12, sqrt(1/12), 100, 12*50, 1)
%       data3 = ItoProject('geometric', 0.09/12, sqrt(0.2/12), 100, 30*12, 1)
%
%   References: Dixit & Pindyck, Investment Under Uncertainty (1994)
%   Chapter 3; Anderson, Business Economics and Finance (2004)
%
%   See also: TrendProject, JumpProject
%
%   Preliminary; 30 nov 2003; rev 18 Dec 2003
%   Patrick L. Anderson
%   (c) 2003 Anderson Economic Group, http://www.andersoneconomicgroup.com 
%   part of Business Economics Toolbox; for use by license only.

%   I. check arguments; insert defaults

if nargin == 0,
    x0 = 100;           %default starting point
    T = 100;            %default length
    plotflag = 1;       %plot flag is positive
    drift = 0.09/12;
    sigma = sqrt(1/12);
    method = 'geometric';
    disp('... using default arguments.');
elseif nargin <3,
    error('Not enough input arguments.');
elseif nargin ==3,
    disp('... using default starting times and length.');
    x0 = 100;           %default starting point
    T = 100;            %default length
    plotflag = 1;       %plot flag is positive
elseif nargin >6,
    error('Too many input arguments.');
end

if x0 < 0 | T<1;
    warning('Starting point less than zero or Time length less than one.');
end


%   II. pre-allocate space; create time index; create random series

%   time index
t = [2:1:T];
%   data series
x = [x0, ones(size(t))];

%   normal random vector
randn('state',sum(100*clock));
eta = [0 randn(size(t))];

%   Weiner Process; dz = eta_t*sqrt(dt)
%   note: dt here should be in periodicity of same units as data;
%   e.g., for monthly data with a yearly variance of 1, dt should be 1/12.
%   We assume dt = 1
z = eta.*sqrt(1);

%   III. Select method; create series
switch lower(method)
    
case 'simple'
    %simple brownian motion (no drift); "random walk" 
    label = 'random walk';
    drift = 0;  %reset here, so that zero drift is shown on graph
    for i = 2:T,
        x(i) = x(i-1) + 0*drift + 1*z(i);
    end
        
        
    
    
case 'drift'
    %brownian motion with drift; dx = alpha*dt + sigma*dz
    label = 'brownian motion with drift';
    for i = 2:T,
        x(i) = x(i-1) + 1*drift + sigma*z(i);
    end
    
    
    
    
case 'geometric'
    %geometric brownian motion, with drift and variance
    label = 'geometric brownian motion'
    for i = 2:T,
        x(i) = x(i-1) + x(i-1)*drift + sigma*x(i-1)*z(i);
    end
    
otherwise
    disp('Unknown method.')    
end

%   IV. Summarize Information

data.method = method;
data.drift = drift;
data.sigma = sigma;
data.x0 = x0;
data.T = T;
data.x = x';
data.z = z';
data.eta = eta';


infocell = {label, ['drift: ', num2str(drift) ], ...
        ['sigma: ', num2str(sigma) ]};




%   V. Plot

if plotflag==0
    % do not plot
else
    figure,
    plot([0, t], x);
    titlestring = 'Ito Process Simulation';
    title(titlestring, 'fontweight', 'bold');
    
    text(.1, .8, infocell, 'units', 'normalized');
    
end