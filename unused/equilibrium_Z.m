
function [ExcessExpRetLocal,ExcessExpRetHedged, ExcessCurrencyReturn]=equilibrium_Z(Matrice, MarketCapEUR, Currencies,lambdaVector)
% Gets global equilibrium excess return 
% according to the methodology developed in Modern Investment Management –
% An Equilibrium Approach,  B. Litterman and the Quantitative Resources Group – Wiley ed. 

% Just to provide a cov matrix to the scripts.
nCountries=max(Currencies);
nAssets=size(MarketCapEUR,2);
nLambda=size(lambdaVector,2)

ExcessExpRetLocal=randn(nLambda,nAssets);
ExcessExpRetHedged=randn(nLambda,nAssets);
ExcessCurrencyReturn=randn(nLambda,nCountries-1);
