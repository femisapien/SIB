% fields='PX_LAST';
% period={'yearly','calendar'};
% sdate='01-jan-2016';
% edate='31-dec-2024';
% 
% c=blp;
% for i=1:length(StockNames)
% iName=StockNames{i,1};
% 
% iData=history(c,iName,fields,sdate,edate,period);
% BBGDATAY{1,i}=iData;
% clear iData iName
% 
% 
% disp(i)
% end
% close(c)
% clear i  fields period c
% 
% sd=year(sdate);
% ed=year(edate);
% ys=sd:ed;ys=ys';
% 
% clear sdate edate

for j=1:size(BBGDATAY,2)
    if isempty(BBGDATAY{1,j})==1,BY{1,j}=[[736694 1;737058 1;737425 1;737790 1;738156 1;738521 1;738885 1;739249 1;739617 1]];
    else
    temp=BBGDATAY{1,j};
    tys=year(temp(:,1));
    for i=1:size(ys,1)
    if isempty(find(tys==ys(i)))==1
        by(i,:)=[NaN NaN];
    else by(i,:)=temp(find(tys==ys(i),1,'last'),:);
    end
    end
    BY{1,j}=by;
    disp(j)
    clear i by temp tys
    end
end
clear j
 
for i=1:size(BY,2)
    temp=BY{1,i};
    rtemp=[Returns(temp(:,2),1,2)];
    RBY{1,i}=rtemp(4:end,:);%cut 3 to get 6 years. Last is current
    last_old{1,i}=temp(end,2);
    
    clear *temp
end
clear i

RBY=cell2mat(RBY);%annual returns
last_old=cell2mat(last_old);%last price of 2008

% tnan=sum(double(isnan(RBY)),2);%number of stocks with no data
% tp=sum(double(RBY>=0),2);%number of stocks with positive returns
% tm=sum(double(RBY<0),2);%number of stocks with negative returns

tnan2=sum(double(isnan(RBY)),1);%number of years with no data for all stocks
tp2=sum(double(RBY>=0),1);%number of of years with positive returns for all stocks
tm2=sum(double(RBY<0),1);%number of of years with negative returns for all stocks

ind=1:1:size(RBY,2);ind=ind';


for i=1:size(RBY,1)
    z=RBY(i,:);
    z=[ind';z];
    z=z';
    z2=sortrows(z,2);
    z2=z2(~isnan(z2(:,2)),:);
    lup=floor(size(z2,1)*0.2);%worst performers
    ldw=floor(size(z2,1)*0.8);%best performers
    bottom=z2(1:lup,1);
    top=z2(ldw:end,1);
    
    i2b=[ind zeros(size(ind))];
    
    for j=1:size(bottom,1)
        i2b(find(i2b(:,1)==bottom(j)),2)=1;
    end
    clear j
    
    B1(:,i)=i2b(:,2);
    
    i2s=[ind zeros(size(ind))];
    
    for j=1:size(top,1)
        i2s(find(i2s(:,1)==top(j)),2)=1;
    end
    clear j
    
    S1(:,i)=i2s(:,2);
    
    clear z* lup ldw bottom top i2b i2s
    disp(i)
end

clear i

B2=tm2';%buy for negative
S2=tp2';%sell for positive

save yearly_data_2024
