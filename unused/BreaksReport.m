function out=BreaksReport(BBGDATA)


for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};
     temp(isnan(temp(:,2)),:)=[];%clear eventual NaN's
     temp(isnan(temp(:,4)),:)=[];%clear eventual NaN's
     temp(isnan(temp(:,5)),:)=[];%clear eventual NaN's
        
     thigh=temp(:,4);%thigh=thigh(~isnan(thigh));
     tlow=temp(:,5);%tlow=tlow(~isnan(tlow));
     tbhigh=[temp(:,1) PatRecBreak(thigh,200,2.5,2,15,1)];
     tbhigh=tbhigh(find(tbhigh(:,2)==1),:);if isempty(tbhigh)==1,tbhigh=[693960 0];end
     tblow=[temp(:,1) PatRecBreak(tlow,200,2.3,3,15,-1)];
     tblow=tblow(find(tblow(:,2)==1),:);if isempty(tblow)==1,tblow=[693960 0];end
     out(i,:)=[tbhigh(end,1)-693960 tbhigh(end,2) tblow(end,1)-693960 tblow(end,2)];
     clear t*
     %disp(i)
end
clear i