function BBGDATA=xEZJoin(BBGDATAt,BBGDATAi)
% xEzJoin2015

for i=1:length(BBGDATAt)
temp1=BBGDATAt{1,i};%BIG MATRIX
temp2=BBGDATAi{1,i};%SMALL MATRIX (DATA UPDATE)

temp=[temp1;temp2];%JOINED DATA

BBGDATA{1,i}=temp;
clear temp*
disp(i)
end
clear i
clear BBGDATAt BBGDATAi


