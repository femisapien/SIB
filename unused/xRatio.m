function out=xRatio(aMin65)
%calculates the ratio of a verified condition of a vector of dates and
%securities

t=[aMin65(:,1) sum(double(isnan(aMin65(:,2:end))),2)];%total nan
t=[t(:,1) size(aMin65,2)-t(:,2)];%non nan
t2=[aMin65(:,1) nansum(aMin65(:,2:end),2)];%total cond verified
tr=[t(:,1) t(:,2) t2(:,2) t2(:,2)./t(:,2)];%dates, total valid, total cond true, ratio
out=tr;