function [results, EficRef, Front_Resamp, Front_ResampR, prop_ResampR, prop_ResampR_std, tem] = prop_mich(series,rf, per_est, assetbound, groups, groupbounds, n_port)

%Função para Gerar Fronteira Eficiente Michaud
%series: Time Series de retornos em % ou preços
%per_est: número de períodos para estimação
%per_aval: número períodos para avaliação

i_ini = 1;
i_tot = size(series,1);
n = 0;
assetbound = assetbound';

%Número de séries simuladas
NRdn = 100;

%número de port gerados
n_geral = n_port;

%Ajusta série
series = AjustaTS(series, 0, 1);
rf = AjustaTS(rf, 0, 1);

mediarf = mean(rf); 

N = size(series,2); % # de ativos

series_ori = series; % Retornos Originais

%Calcula as series de excesso de retorno
for i = 1:N
   series(:,i) = series(:,i) - rf;
end

i_ini = 1;

%define a serie de interesse
series_i = series(i_tot-per_est:i_tot,:);
rf_i = rf(i_tot-per_est:i_tot,:);
rf_med = mean(rf_i);
i_tot2 = size(series_i,1);
T = size(series_i,1); % numero de observacoes  
ExpReturn = mean(series_i,1);
ExpCovariance = cov(series_i);

%Modelo Markowitz
[PortRiskM, PortReturnM, PortWtsM] = frontcon(ExpReturn,ExpCovariance,n_geral);

PortReturnM = PortReturnM + rf_med;

%Modelo Histórico Resampled (restrito e não restrito)
for ii = 1:NRdn
    R = mvnrnd(ExpReturn,ExpCovariance,T);
    ExpReturnRes = mean(R,1);
    ExpCovariance1Res = cov(R);
    %sem restrição
    [PortRisk, PortReturn, PortWts] = frontcon(ExpReturnRes,ExpCovariance1Res,n_geral);
    prop_Hist_Simul(:,:,ii) = PortWts';
    ret_Hist_Simul(:,:,ii) = PortReturn';
    risk_Hist_Simul(:,:,ii) = PortRisk';
    %restrito
    [PortRiskR, PortReturnR, PortWtsR] = frontcon(ExpReturnRes,ExpCovariance1Res,n_geral, [], assetbound, groups, groupbounds);
    prop_Hist_SimulR(:,:,ii) = PortWtsR';
    ret_Hist_SimulR(:,:,ii) = PortReturn';
    risk_Hist_SimulR(:,:,ii) = PortRisk';
end

prop_Resamp = mean(prop_Hist_Simul,3);
prop_Resamp_std = std(prop_Hist_Simul,0,3);
prop_ResampR = mean(prop_Hist_SimulR,3);
prop_ResampR_std = std(prop_Hist_SimulR,0,3);
prop_Mark = PortWtsM';

%Calcula o limite de tracking error
for ii = 1:NRdn
    for iii = 1:n_geral
        te(ii,iii) = sqrt((prop_Hist_SimulR(:,iii,ii) - prop_ResampR(:,iii))'*ExpCovariance*(prop_Hist_SimulR(:,iii,ii) - prop_ResampR(:,iii)));
    end
end

for iii = 1:n_geral
   tem(1,iii) = quantile(te(:,iii), 0.95); 
end

ret_Resamp = mean(ret_Hist_Simul,3);
ret_Resamp_std = std(ret_Hist_Simul,0,3);
risk_Resamp = mean(risk_Hist_Simul,3);
risk_Resamp_std = std(risk_Hist_Simul,0,3);

ret_ResampR = mean(ret_Hist_SimulR,3);
ret_ResampR_std = std(ret_Hist_SimulR,0,3);
risk_ResampR = mean(risk_Hist_SimulR,3);
risk_ResampR_std = std(risk_Hist_SimulR,0,3);


for i = 1:size(prop_Resamp,2)
    Front_Resamp(i,1) = ExpReturn*prop_Resamp(:,i) + rf_med;
    Front_Resamp(i,2) = (prop_Resamp(:,i)'*ExpCovariance*prop_Resamp(:,i))^(1/2);
    
    Front_ResampR(i,1) = ExpReturn*prop_ResampR(:,i) + rf_med;
    Front_ResampR(i,2) = (prop_ResampR(:,i)'*ExpCovariance*prop_ResampR(:,i))^(1/2);
    
    %Retornos passados
    Ret_Resamp(:,i) = series_ori*prop_Resamp(:,i);
    Ret_ResampR(:,i) = series_ori*prop_ResampR(:,i);
    Ret_Mark(:,i) = series_ori*prop_Mark(:,i);   
end

X = [Ret_Mark Ret_Resamp Ret_ResampR];

for i = 1:size(X,2)
   Xrf(:,i) = X(:,i) - rf;
end

descX = Descritivos(X);

descXrf = Descritivos(Xrf);

%Eficiência Restrito
iii = 0;
for i=1:n_geral
    controle = 0;
    ii = 1;
    RiskRef(i,1) = Front_ResampR(i,2);
    while ii <= n_geral
        if Front_Resamp(ii,2) > RiskRef(i,1) 
            if ii == 1
                Ret_Tot = Front_Resamp(ii,1);
            else
                Ret_Tot = (Front_Resamp(ii,1) - Front_Resamp(ii - 1,1))*(RiskRef(i,1) - Front_Resamp(ii - 1,2));
                Ret_Tot = (Ret_Tot/(Front_Resamp(ii,2) - Front_Resamp(ii - 1,2)))+Front_Resamp(ii - 1,1);
            end
            iii = iii + 1;
            Front_interp(iii) = Ret_Tot;
            ii = n_geral;
            controle = 1;
        end
        ii = ii + 1;
    end
    if controle == 0 
        Ret_Tot = Front_ResampR(n_geral,1)
        iii = iii + 1;
        Front_interp(iii) = Ret_Tot;
    end
    EficRef(i,1) = Front_ResampR(i,1)/Ret_Tot;
    
    %Correção Convexidade
    if EficRef(i,1) > 1
        EficRef(i,1) = 1;
    end 
end

% figure(80)
% plot(Front_Resamp(:,2), Front_Resamp(:,1), 'black')
% hold on
% plot(PortRiskM, PortReturnM, 'red')
% plot(Front_ResampR(:,2), Front_ResampR(:,1), 'blue')
% hold off
% 
% figure(90)
% plot(RiskRef, EficRef)


EficRef = [RiskRef EficRef];
Front_Resamp;
Front_ResampR;
prop_ResampR;
prop_ResampR_std;
tem = [RiskRef tem'];
 
results.descX = descX;
results.descXrf = descXrf;
results.X = X;
results.Xrf = Xrf;
results.propResamp = prop_Resamp;
results.propResamp_std = prop_Resamp_std;
results.propResampR = prop_ResampR;
results.propResampR_std = prop_ResampR_std;
results.propMark = PortWtsM';
results.EficRef = [RiskRef EficRef];
results.risk_ResampR = risk_ResampR;
results.risk_ResampR_std = risk_ResampR_std;







