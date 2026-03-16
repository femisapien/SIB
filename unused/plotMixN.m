
function g = plotMixN(param, MNmin, MNmax, MNstep)

z=MNmin(1,1):MNstep(1,1):MNmax(1,1); 
z=z';
%z=-0.040:0.001:0.040; 

%        figure(1);
%        hold on;

    %    for i = 1 : col

            %subplot(i)
             f = param(5,1) * pdf('Normal',z,param(1,1),param(2,1)) +...
              (1-param(5,1)) * pdf('Normal',z,param(3,1),param(4,1));
            %plot(z,f);   
    %    end
        %hold off;
%f = beta(5) * pdf('Normal',z,beta(1),beta(2)) +...
%              (1-beta(5)) * pdf('Normal',z,beta(3),beta(4));

%plot(z,f);      

ndad = (MNmax(1,1) - MNmin(1,1)) / MNstep(1,1) + 1;
for i=1:ndad
   g(i,1) = z(i,1);
   g(i,2) = f(i,1);
end


end

