function fp=FastDropRise2(SRSI,hotp,plimit,dir)
for i=1:size(SRSI,2)
     x=SRSI{1,i};%get data
     if dir==1%long/max/p high (column 4)/>=
     
     if isempty(min(find(x(:,2)>=hotp)))==1
          fp(i,1)=0;
     else
          x1=min(find(x(:,2)>=hotp));%get the hot, if exists/min refers to first here, not min quantity
          if isempty(find(x(:,2)<=plimit))==1
             x2=size(x,1);
          else
             x2=double(find(x(:,2)>=plimit)>min(find(x(:,2)>=hotp))).*double(find(x(:,2)>=plimit));%finds above 40 after the Hot 
             x2(find(x2==0))=[];  
             if isempty(x2)==1, fp(i,1)=0;
               else
                   x2(find(x2(:,1)==0))=[];%clear zeros that appear in the above comparison
                   x2=min(x2);%first on threshold after hot hit
                   x3=x(x1:x2,4);
                      if isempty(x3(~isnan(x3)))==1, clear x3, x3=x(x1:x2,3);end% if not high then get last
                   x4=max(x3);
                   x5=x(x2:end,4);
                      if isempty(x5(~isnan(x5)))==1, clear x5, x5=x(x2:end,3);end
                   x6=max(x5);
                      if x4>x6, fp(i,1)=1;else fp(i,1)=0;end
               end
          end
     end
    clear x* 
     elseif dir==-1%short/min/<=
          
          if isempty(min(find(x(:,2)<=hotp)))==1
          fp(i,1)=0;
     else
          x1=min(find(x(:,2)<=hotp));%get the hot, if exists/min refers to first here, not min quantity
          if isempty(find(x(:,2)>=plimit))==1
             x2=size(x,1);
          else
             x2=double(find(x(:,2)>=plimit)>min(find(x(:,2)<=hotp))).*double(find(x(:,2)>=plimit));%finds above 40 after the Hot 
             x2(find(x2==0))=[];    
             if isempty(x2)==1, fp(i,1)=1;
               else
                   
                   x2=min(x2);%first on threshold after hot hit
                   x3=x(x1:x2,5);
                      if isempty(x3(~isnan(x3)))==1, clear x3, x3=x(x1:x2,3);end% if not high then get last
                   x4=min(x3);
                   x5=x(x2:end,5);
                      if isempty(x5(~isnan(x5)))==1, clear x5, x5=x(x2:end,3);end
                   x6=min(x5);
                      if x4>=x6, fp(i,1)=0;else fp(i,1)=1;end
               end
          end
          end
     end
            
          
end
clear i
          