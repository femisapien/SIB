function [ExcessReturn MarketCapEUR] = ComputeExcessRet_Z(FinancialSeries,idCurrencyFSeries,LiborRates,idCurrencyLIBOR,ExchRates,idCurrencyExchSeries,MarketCap)
% Simply elaborate input data to get excess return over LIBOR anc covert
% market capitalization in base currency
 
nData=size(FinancialSeries,1);
nSeries=size(FinancialSeries,2);
nSeriesExchRate=size(ExchRates,2);

ExcessReturn=rand(nData-1,nSeries+nSeriesExchRate);
MarketCapEUR=100*ones(1,nSeries);
