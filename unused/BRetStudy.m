for i=1:size(BONDS,2)
    RBONDS{1,i}= [BONDS{1,i}(:,1)-693960 ...
                  Returns(BONDS{1,i}(:,2),20,2) ...% 1 month
                  Returns(BONDS{1,i}(:,2),41,2) ...% 2 months
                  Returns(BONDS{1,i}(:,2),63,2) ...% 3 months
                  Returns(BONDS{1,i}(:,2),125,2)...% 6 months
                  Returns(BONDS{1,i}(:,2),250,2)]; % 1 year
end
clear i