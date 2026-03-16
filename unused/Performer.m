function [STAT,RS]=Performer(close,s,wf)

%s2=[0;s(1:end-1,1)];%if using opening price then signla in t has to catch opening in t+1
%w=[1;2;3;4;5;6;7;8;9;10;11;12;13;14;15;16;17;18;19;20;40;60];%default vector of durations
w=1:1:wf;

for i=1:length(w)
sp=find(s==1);%start points from signal series
ep=sp+w(i);%end points using duration

%cut out of sample ends
sp(find(ep>=size(close,1)),:)=[];
ep(find(ep>=size(close,1)),:)=[];

%create price points
ss=close(sp,1);
es=close(ep,1);

rs=(es-ss)./ss;%return series

stat=[length(rs) nanmin(rs) nanmax(rs) nanmean(rs) nanstd(rs) sum(double(rs>0)) sum(double(rs<0))];%stats

RS{i,1}=rs;
STAT{i,1}=stat;

clear sp ep ss es rs stat
end
clear i 

STAT=cell2mat(STAT);

STAT=[STAT(:,1:5) STAT(:,6)./STAT(:,1) STAT(:,7)./STAT(:,1)];

subplot(2,3,1), plot(w,STAT(:,2)*100,'-o'), title('Maximum Drawdowns (%)')%,set(gca,'XTick',w)
subplot(2,3,2), plot(w,STAT(:,3)*100,'-o'), title('Maximum Returns (%)')
subplot(2,3,3), plot(w,STAT(:,4)*100,'-o'), title('Average Returns (%)')
subplot(2,3,4), plot(w,STAT(:,5),'-o'), title('Coeffcient of Variation of Returns')
subplot(2,3,5), plot(w,STAT(:,6)*100,'-o'), title('% of Positive Returns')
subplot(2,3,6), plot(w,STAT(:,7)*100,'-o'), title('% of Negative Returns')
