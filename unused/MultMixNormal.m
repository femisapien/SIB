function Param = MultMixNormal(X);

D = size(X,2);
beta = zeros(D,5);

for i = 1 : D

    beta(i,:) = test_mlmix1( X(:,i)  );

end


%SigmaX = cov(X);

%[ExpReturn, SigmaX, NumEffObs] = ewstats(X, 0.94);

Param=beta';

end