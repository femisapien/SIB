function [ExpRetLocal,ExpRetUnHedged]=ExcessRet2Ret_Z(ExcessExpRetLocal,ExcessExpRetHedged,ExcessCurrencyReturn,LiborRates,idCurrencyLIBOR,idCurrencyFSeries,idCurrencyExchSeries)
%Converts excess return in absolute return

n=size(ExcessExpRetHedged,2);
m=size(ExcessExpRetHedged,2);

ExpRetLocal=randn(n,m);
ExpRetUnHedged=randn(n,m);
