function [SigmaBL, ExpectedRetBL] = masterJL(LiborRates, idCurrencyLIBOR, MarketCap, FinancialSeries, idCurrencyFSeries, ExchRates, idCurrencyExchSeries, Views, lambda)
 

%clear  all
%ImpDir='.\'

%  Vector listing  all   currency  in  the  example (first currency is the
%  investor's currency, e.g. Euro). The software should contain the
%  possibility to change the base currency which will be moved to the first
%  position in the vector, but in that case exchange rates should be
%  adapted (see following code)
%CurrencyString=['EUR';'USD';'JPY'];     

% [LiborRates LiborCurrency ] =xlsread([ImpDir 'InputXLS.xls'],'LIBOR');              % Libor rates. Column header: currency.
% [MarketCap SerieName ]=xlsread([ImpDir 'InputXLS.xls'],'MarketCaps');               % Market capitalization in the original currency
% [FinancialSeries SerieName ]=xlsread([ImpDir 'InputXLS.xls'],'FinancialSeries');    % Financial time series (all asset class except currencies)
% [ExchRates CurrencyName ]=xlsread([ImpDir 'InputXLS.xls'],'ExchangeRates');         % Exchange rates (number of foreing currency units for 1 unit of investor currency)

% Converts currency name in currency (numeric) ids
% [idCurrencyLIBOR]=ConvertCurrency2Id(char(LiborCurrency(1,2:end)),CurrencyString);
% [idCurrencyFSeries]=ConvertCurrency2Id(char(SerieName(1,2:end)),CurrencyString);
% [idCurrencyExchSeries]=ConvertCurrency2Id(char(CurrencyName(1,2:end)),CurrencyString);

LiborRates = LiborRates/100.;

%Compute excess return over libor for a Euro (first currency) denominated investor
[Ret MarketCapEURLitterman]= ComputeExcessRet_Z(FinancialSeries,idCurrencyFSeries,LiborRates,idCurrencyLIBOR,ExchRates,idCurrencyExchSeries,MarketCap) 

% Variance covariance matrix calculation
LittermanMatrix= covariancematrix_Z(Ret);

%In this implementation you have to choose an acceptable range for market
%lambda
lambdaVector=[1:0.5:6];

% Litterman's global equilibrium model
% Output: Local currency excess expected  returns
% and Hedged excess expected  returns  for Euro (first % currency) denominated investor
[ExcessExpRetLocal,ExcessExpRetHedged, ExcessCurrencyReturn]=equilibrium_Z(LittermanMatrix, MarketCapEURLitterman, idCurrencyFSeries,lambdaVector);

% Converts expected excess return in local and Euro (first % currency) denominated
% investor expected returns
[ExpRetLocal,ExpRetUnHedged]=ExcessRet2Ret_Z(ExcessExpRetLocal,ExcessExpRetHedged,ExcessCurrencyReturn,LiborRates,idCurrencyLIBOR,idCurrencyFSeries,idCurrencyExchSeries);

%Now from the interface you have to choose a specific lambda
%Lambda=2;
idLambda=find(lambdaVector==lambda);

% View on each asset. If you have no view on a particular asset set in
% equal to equilibrium unhedged return (default). The software should offer a form
% to manually input your view

if (Views(1,1) == -100)
    view = ExpRetUnHedged(idLambda,:);
else
    view = Views;
end


% Black and Litterman's Model
% You can handle different methologies to deal with bayesian uncertainty
method = 1; %Default

%You need series only for financial asset (not exchange rates)
nSeries=size(ExpRetUnHedged,2);
covMatrix=LittermanMatrix(1:nSeries,1:nSeries);

% Black Litterman Model
[SigmaBL, ExpectedRetBL]=BlackLittermanBI_Z(ExpRetUnHedged(idLambda,:),view,covMatrix,method)

% Now you have the basic ingredients (Covariance Matrix and Expected
% Returns) to proceed with a classical mean-variance optimization
P=1



