function [xMAa, xMAb]=xMaCheck(DMA1t)
%checks if price is above or below MA
for i=1:length(DMA1t)
    tempd1=DMA1t{1,i};
    xMAa{1,i}=[tempd1 double(tempd1(:,2)>tempd1(:,3))];%price above MA
    xMAb{1,i}=[tempd1 double(tempd1(:,2)<tempd1(:,3))];%price below MA
    clear tempd1* 
%     disp(i)
end

clear i 
