function out=xMaxMin(BBGDATA,w1,xtype,dd,previous_data)
%function to calculate Highs and Lows with daily data

%If xtype=0 will run entire legth;if xtype=1 will run only selected
% if xtype==1, dd=2;else dd=0;end %NUMBER OF DAYS TO GO BACK
if xtype==0,previous_data=[];end


for j=1:length(BBGDATA)
    temp1=[BBGDATA{1,j}(:,1) BBGDATA{1,j}(:,4)];%HIGHS
    temp2=[BBGDATA{1,j}(:,1) BBGDATA{1,j}(:,5)];%LOWS

%HANDLE ERROR IF TS<W
if length(temp1)<w1+dd,
    temp12=fints(temp1);
    temp22=fints(temp2);
    nMaxMinf=[temp12.dates NaN(length(temp12),2)];%IF SIZE IS SMALL THEN ZERO/NaN EVERYTHING
else
    if xtype==0,
temp12=fints(temp1);
temp22=fints(temp2);
    else
        temp1=temp1(end-w1+1-dd+1:end,:);%adjust to get correct number of obervations (NOT SURE ABOUT THIS)
        temp2=temp2(end-w1+1-dd+1:end,:);
        temp12=fints(temp1);
        temp22=fints(temp2);
    end
        
%ALLOCATE SPACE TO SAVE TIME
nMax=NaN(length(temp12),1);
nMin=NaN(length(temp12),1);

%ind=zeros(length(temp2),1);

for i=1:length(temp12)-w1+1
    [m1,inMax]=nanmax(temp12(i:w1+i-1));
    [m2,inMin]=nanmin(temp22(i:w1+i-1));
    %ind(w+i-1,1)=ndx;
    
    if inMax==w1,
        nMax(w1+i-1,1)=1;
    else nMax(w1+i-1,1)=0;
    end
    
    if inMin==w1,
        nMin(w1+i-1,1)=1;
    else nMin(w1+i-1,1)=0;
    end
    
    clear m1 m2 inMax inMin
end
clear i  
nMaxMin=[temp12.dates temp12.dates.*nMax temp12.dates.*nMin];
%nMaxMin=[temp1(:,1) temp1(:,1).*nMax temp1(:,1).*nMin];
nMaxMinf=zeros(size(nMaxMin));

for k=1:length(nMaxMin)
    nMaxMinf(k,1)=nMaxMin(k,1);%-693960;
    if isnan(nMaxMin(k,2))==1,
        nMaxMinf(k,2)=NaN;
    elseif nMaxMin(k,2)>0,
            nMaxMinf(k,2)=1;
        else nMaxMinf(k,2)=0;
    end
    
    if isnan(nMaxMin(k,3))==1,
        nMaxMinf(k,3)=NaN;
    elseif nMaxMin(k,3)>0,
            nMaxMinf(k,3)=1;
        else nMaxMinf(k,3)=0;
    end
end
clear k
end%END IF OF SMALL SIZE

clear temp* nMaxMin
MAXMIN65i{1,j}=nMaxMinf;
clear nMax nMin nMaxMinf
disp(j)
end
%TAKES ALMOST 4 SECONDS TO RUN
% FIND A WAY TO EXECUTE ONLY FOR LAST DATE AND INCREMENT

clear j w1 dd 
if xtype==1,
    MAXMIN65i=xEZJoin(previous_data,MAXMIN65i);
end

out=MAXMIN65i;

   
    