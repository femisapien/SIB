function y=fun_obj(omega_k,wtotobj_k,coef_aver,tau,sigma,p_k,reteq,Q_k)
%Archivo que define la funcion a minimizar para hallar la volatilidad
%implìcita del la k-ésima perspectiva bajo el enfoque de Idzorek(2004).

%Los inputs de la función son:
%wtotobj_k=Vector de ponderaciones objetivo basado en la desviaciòn dada.
%tau=Confianza sobre los excesos de retorno de equilibrio.
%coef_aver=Coeficiente de Aversión al riesgo
%sigma=Matriz de Covarianzas de los activos.
%p_k=k-ésima perspectiva seleccionada (absoluta o relativa)
%reteq=Vector de retornos de exceso de equilibrio.
%Q_k=Exceso de Retorno (absoluto o relativo) del k-ésimo retorno.

y=wtotobj_k-(coef_aver*sigma)\((inv(tau*sigma)+p_k'*(1/omega_k)*p_k)\ ...
    (((tau*sigma)\reteq)+(p_k'*(1/omega_k)*Q_k)));
