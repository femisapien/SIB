function out=IntPlot(series,convert,maxd)
%C1 - date
%C2 - high
%C3 - low
%C4 - close


%import series
%series=zeros(12146,5);


if convert==1
%convert dates
series(:,1)=series(:,1)+693960;
end

%find breaks - part 1
for i=2:size(series,1),ind(i,1)=day(series(i,1))==day(series(i-1,1));end, clear i
ind=double(ind);

%find breaks - part 2
ind2=double(ind(:,1)==0);

%count breaks
tb=sum(ind2);

%get break points
ind3=find(ind2==1);

%break in days
for i=2:tb,cseries{i-1,1}=series(ind3(i-1):ind3(i)-1,2:end);end, clear i
ind3=[1;ind3];%adjust to begin at 1

if maxd~=0,np=maxd;else np=size(cseries,1);end
for i=1:np
    temp=cseries{i,1};
    subplot(ceil(np/5),5,i)
    %breaks in lines with five days, atrading week but not set to start on monday.
    %The columns then give a notion of how the same weekday behaves over time.
    plot(1:size(temp,1),temp(:,1),'g',1:size(temp,1),temp(:,2),'r',1:size(temp,1),temp(:,3),'b')
    %The plot gives low (red), high (green) and last (blue) prices of the
    %interval.
    hold on
    clear temp;
    hold off
end
clear i ind* tb
out=cseries;