function out=ADLN(iname,ts)
%compute ADLN index for a given index name
%
%inputs
     %iname --> the index name. this is case sensitive, so use CAPS.
     %ts --> length to be used in calculations
     %
     %
     %
% ***  USES THE FUNCTION GetIndexMembers  ***     


%get names
ms=GetIndexMembers(iname);
disp('index members loaded')
%inform how many members
disp(size(ms,1))

%the same old method
for i=1:size(ms,1)
%open the stock i as temp line     
tempn=ms{i,1};
if isempty(str2num(ms{i,2}))==1
     tempw=0;
else tempw=str2num(ms{i,2});
end
%then go to bloomberg to get the data
cblp=bloomberg;
%if isconnection(cblp)==1,disp('Connected');else, disp('Not Connected');end
tempd=fetch(cblp,sprintf('%s Equity',tempn),'HISTORY','PX_LAST',datestr(today-ts),datestr(today),'dis');
close(cblp)
clear cblp
%the old method within the old method
%clear dates
tempd(:,1)=[];
%calculates returns to see who is up and who is down
tempr=Returns(tempd,1,2);
%binary to indicate who is up and who is down
tempsp=tempr>0;
tempsn=tempr<0;tempsn=-1.*tempsn;%trick to assign negative sign to down moves
% temps=tempsp+tempsn;
% clear tempsp tempsn
tempswp=tempw.*tempsp;
tempswn=tempw.*tempsn;
tempsrp=abs(tempr).*tempsp;
tempsrn=abs(tempr).*tempsn;
tempswrp=tempw.*tempsp.*abs(tempr);
tempswrn=tempw.*tempsn.*abs(tempr);
seccell{i,1}=[tempsp tempsn tempswp tempswn tempsrp tempsrn tempswrp tempswrn];
clear temp*  
%disp(i)
end
clear i ts
disp('historical data loaded')

%adjustment to solve problem of short series (IPOS)
%create a matrix of zeros with as many rows as the maximum number of rows in the original cell, 
%then join above real data

for i=1:size(seccell,1),a(i)=size(seccell{i,1},1);end,clear i,mxa=max(a);clear a%find maximum number of rows

for i=1:size(seccell,1)
     temp=seccell{i,1};
     if size(temp,1)<mxa
          temp=[zeros(mxa-size(temp,1),8);temp];
     end
     seccell2{i,1}=temp;
     clear temp
end
clear i mxa

seccell=seccell2;

for j=1:size(seccell{1,1},1)%days
for i=1:size(seccell,1)%secs
     tsec=seccell{i,1}(j,:);
     sc2(i,:)=tsec;
     clear tsec
end
sc3{1,j}=sc2;
clear sc2
end
clear i j seccell

for i=1:size(sc3,2), temp=sc3{1,i};outt(i,:)=sum(temp);clear temp;end;clear i
clear sc3

out=[outt(:,1) outt(:,2) outt(:,1)+outt(:,2) ...% up // down // diff in absolute numbers: x issues up, y issues down
     outt(:,1)./(abs(outt(:,1))+abs(outt(:,2))) outt(:,2)./(abs(outt(:,1))+abs(outt(:,2)))...% %up  // %down 
     outt(:,1)./(abs(outt(:,1))+abs(outt(:,2)))+outt(:,2)./(abs(outt(:,1))+abs(outt(:,2)))...% %diff
     outt(:,3) outt(:,4) outt(:,3)+outt(:,4)...% w up // w down // w diff
     outt(:,5) outt(:,6) outt(:,5)+outt(:,6) ...%r up // r down // r diff
     outt(:,7) outt(:,8) outt(:,7)+outt(:,8)];%wr up // wr down // wr diff

disp('Done')


          
     