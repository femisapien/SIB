function [DMA1, DMA2, WMA1, WMA2]=xMAfun(BBGDATA,d1,d2,w1,w2)
%nMAfun

%DAILY PARAMETERS
% d1=50;
% d2=200;

%WEEKLY PARAMETERS 
% w1=13;
% w2=30;


%DAILY MA
for i=1:length(BBGDATA)
    temp=[BBGDATA{1,i}(:,1) BBGDATA{1,i}(:,2)];
    
    if size(temp,1)<d1+5 %DAILY MA1
        d11=size(temp,1)-5;
    dMA1=tsmovavg(temp(:,2),'s',d11,1);
    else
        dMA1=tsmovavg(temp(:,2),'s',d1,1);
    end
    dMA1=[temp dMA1];
    
    if size(temp,1)<d2+5%DAILY MA2
        d21=size(temp,1)-5;
    dMA2=tsmovavg(temp(:,2),'s',d21,1);
    else
        dMA2=tsmovavg(temp(:,2),'s',d2,1);
    end
    dMA2=[temp dMA2];
    
    DMA1{1,i}=dMA1;
    DMA2{1,i}=dMA2;
  
    clear dMA* temp d11 d21 
  disp(i)
end
clear i d1 d2 


%CREATE WEEKLY DATA(USE xWA function, nearest value)

%WEEKLY MA
BDATA=xWA(BBGDATA,1);

for i=1:length(BDATA)
    temp=[BDATA{1,i}(:,1) BDATA{1,i}(:,2)];
    
    if size(temp,1)<=w1
        wMA1=NaN(size(temp,1),1);
    else        
        wMA1=tsmovavg(temp(:,2),'s',w1,1);
    end
    wMA1=[temp wMA1];
    
    if size(temp,1)<=w2
        wMA2=NaN(size(temp,1),1);
    else
        wMA2=tsmovavg(temp(:,2),'s',w2,1);
    end
    wMA2=[temp wMA2];
    
    WMA1{1,i}=wMA1;
    WMA2{1,i}=wMA2;
  
    clear wMA* temp w11 w21
disp(i)
end
clear i w1 w2


    
    