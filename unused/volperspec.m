function omega_m=volperspec(reteq,tau,sigma,coef_av,P,Q,weq,conf)
%Archivo que permite obtener la matriz diagonal de volatilidades de las
%expectativas en función a un vector de confianza [0%-100%]sobre el view.
%Esta basada en el método propuesto por Idzorek(2004).

%Los inputs de la función son:
%reteq=Vector de Excesos de Retorno de Equilibrio;
%tau=Nivel de Confianza respecto al vector de excesos de retorno;
%sigma=Matriz de Covarianzas de los activos.
%coef_av=Es el coeficiente de Aversión al Riesgo.
%P=Matriz de Perspectivas (absolutas o relativas)
%Q=Vector de views sobre las perspectivas (absolutas o relativas)
%conf=Vector de confianza en los views.

%1.-Determinar los el número de perspectivas y activos y generar la matriz
%omega en base al número de perspectivas
[npersp nact]=size(P);
omega_m=eye(npersp);

%2.-Verificar que los vectores de retornos y pesos de equilibrio, de confianza sean
%vectores columna de lo contrario transformarlos.
[nfilreteq ncolreteq]=size(reteq);
[nfilweq ncolweq]=size(weq);
[nfilconf ncolconf]=size(conf);
if nfilreteq==1
    reteq=reteq';
end
if nfilweq==1
    weq=weq';
end
if nfilconf==1
    conf=conf';
end

%3.-Calcular para cada opinión el vector rettot_ tratando a cada opinión
%como si fuera la única opinión y con una confianza del 100%.
for i=1:npersp
    rettot_k=reteq+((tau*sigma*P(i,:)')/(P(i,:)*tau*sigma*P(i,:)'))* ...
        (Q(i,1)-P(i,:)*reteq);
    
%4. -Se calcula el vector de ponderaciones wtot_k basado en una confianza
%del 100% en la i-ésima opinión, utilizando la optimizaciòn no restringida.
    wtot_k=(coef_av*sigma)\rettot_k;
    
%5. -Se calcula las máximas desviaciones respecto al vector de pesos de
%equilibrio ocasionadas por la confianza del 100% en la i-ésima
%perspectiva.
    desvtot_k=wtot_k-weq;
    
%6.- Multiplicar los elementos de desvtot_k por la confianza en la i-ésima
%perspectiva especificada por el inversionista para estimar la desviaciòn
%deseada causada por la perspectiva i-ésima.
    tilt_k=desvtot_k*conf(i,1);
    
%7.- Estimar el vector de ponderaciones objetivo, wtotobj_k, basado en la
%desviación dada.
    wtotobj_k=weq+tilt_k;
    
%8.- Encontrar el valor de omega_k (k-ésimo elemento de la diagonal de
%omega) que minimiza los errores al cuadrado de la función objetivo
%fun_obj.m
%Se impone la restricción que las volatilidades obtenidas deben ser
%positivas y se da una volatilidad inicial de 0.05pb
    f=@(omega_k) fun_obj(omega_k,wtotobj_k,coef_av,tau,sigma,P(i,:),reteq,Q(i,1));
    opciones=optimset('TolFun',1e-05,'Tolx',1e-10,'MaxIter',1000,'Display','off');
    omega_k=lsqnonlin(f,0.000005,0,[],opciones);
    omega_m(i,i)=omega_k;
end


