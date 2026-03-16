% c=bloomberg;
% data = fetch(c, 'SPX Index', 'HISTORY', 'Last_Price', '04/01/1935', '01/31/2012');
% close(c)
% clear c
% 
% ma1=ma(data(:,2),10);
% data(:,3)=ma1;
% ma1(:,1)=[];
% 
% s=size(data(:,3));
% for i=10:s
%     if data(i,2)>data(i,3) temp(i,:)=1;     
%     else temp(i,:)=-1; end           
% end
% data(:,4)=temp;
% clear temp
% 
% for i=10:s
%     if data(i-1,4)==data(i,4) temp(i,:)=0;
%     else temp(i,:)=data(i,4);
%     end
% end
% data(:,5)=temp;
% clear temp;
% 
% firstind=find(data(:,5)==1);
% firstind(:,2)=1; 
% indices=find(data(:,5)==-1);
% indices(:,2)=-1; 
% retval=[data(firstind(:,1),1)-693960 data(indices(:,1),1)-693960 (data(indices(:,1),2)-data(firstind(:,1),2)./data(firstind(:,1),2)) round(indices(:,1)-firstind(:,1)./30)];%returns and duration
% 
% k=1;
% while k<=length(firstind)
%     for i=firstind(k,1):indices(k,1)
%         bucket(i-firstind(k,1)+1,k)=data(i,2);
%     end
%     k=k+1;
% end
% 
% temp=1+(0.01*retval(:,3));
% retval(:,5)=prod(temp)-1;%calculate acc return
% retval(:,5)=retval(:,5)(isfinite(retval(:,5)));
% clear temp;
% 
% for i=1:length(firstind)
%     new_bucket=find(bucket(:,i));
%     retval(i,6)=100*(maxdrawdown(bucket(new_bucket,i)));%max drawdown
% end
% 
% for i= 1:length(firstind)
%     temp=data(firstind(i,1):indices(i,1),:);
%     retval(i,7)=100*((temp(end,2)-data(firstind(1,1),2))/data(firstind(1,1),2));%B&H return
% end
% clear temp;
% 
% for j=1:length(firstind)
%     temp=data(1:indices(j,1),:);
%     retval(j,8)=100*(maxdrawdown(temp(:,2)));%B&H max drawdown
% end
% clear temp;
%            
% 
%         
% 
%             
% 
% 
% 
% 
% 
% 
% 
% 
% 
% 
% 
%     
