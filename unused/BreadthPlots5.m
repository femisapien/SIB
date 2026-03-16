function out=BreadthPlots5(sectype,enew,emailys2)
feed=sprintf('%s_breadth_%s_5.mat',sectype,enew);
feed=strcat('database\sector_pdf\',feed);
load(feed)
disp('Breadth Data Loaded!')
%plot construction
%  ----------     ----------     ----------     ----------
%  |  241   |     |  242   |     |  243   |     |  244   |
%  |  A/D   |     |  NEW   |     | ISSUES |     | ISSUES |
%  |  NET   |     |  HIGHS |     | ABOVE  |     | ABOVE  |
%  |        |     |  65    |     | MA 50  |     | MA 200 |
%  |        |     |  DAYS  |     |  DAYS  |     |  DAYS  |
%  ----------     ----------     ----------     ----------  
%  ----------     ----------     ----------     ----------
%  |  245   |     |  246   |     |  247   |     |  248   |
%  |  A/D   |     |  NEW   |     | ISSUES |     | ISSUES |
%  |  CUM.  |     |  LOWS  |     | BELOW  |     | BELOW  |
%  |        |     |  65    |     | MA 50  |     | MA 200 |
%  |        |     |  DAYS  |     |  DAYS  |     |  DAYS  |
%  ----------     ----------     ----------     ----------  

clear mid2
% midsector(main(:,1)==0)=[];
w=tabulate(midsector);
w=sortrows(w,[1]);
w(:,3)=[];
w2={'All Stocks' sum(cell2mat(w(:,2)))};

w(end+1,:)=w2;

for i=1:size(w,1),mid2{i,1}=strcat(w{i,1},' - ',num2str(w{i,2}),' Stocks');end,clear i
clear w

clear  StockNames midsector p q x ycut upsmid out mid BBGDATA H L R *all MM200 MM50 MP200 MP50 MP50S* MP200S* MM50S* MM200S* 
for i=1:size(mid2,1)
xl=D(end,1):-270:D(1,1);%create date label
xl=xl';%transform in column vector
xl=sortrows(xl);%sort ascending

D2=D(53:end,1);
xl2=D2(end,1):-180:D2(1,1);
xl2=xl2';%transform in column vector
xl2=sortrows(xl2);

D3=D(53:end,1);
xl3=D3(end,1):-210:D3(1,1);
xl3=xl3';%transform in column vector
xl3=sortrows(xl3);

D4=D(53:end,1);
xl4=D4(end,1):-180:D3(1,1);
xl4=xl4';%transform in column vector
xl4=sortrows(xl4);

plast=45;%position of last value, relative to y-axis
pmax=0.075;%position of max value (and min in case of a/d net) relative to x and y axis
plim=0.025;%parameter to fix y-axis
fvert=5;%font of y-label
ftag=4;%font for tags (last, max, min)
flabel=4;
%i=3;%sector numbr, according to list mid2. for tests

% %241
% subplot(2,4,1),plot(D2,ADSmid(53:end,i),'LineWidth',0.3)%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
% hold on
% plot(D2,ma(ADSmid(53:end,i),10),'r','LineWidth',1)
% hold off
% xlabel('Adv/Decl Net Line','FontSize',fvert,'FontWeight','bold')
% set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
% axis([D2(1,1) D(end,1)+30 min(ADSmid(53:end,i))-1.5*plim*min(ADSmid(53:end,i)) max(ADSmid(53:end,i))+plim*max(ADSmid(53:end,i))]) 
% %-----
% strl(1)={'Last'};
% strl(2)={sprintf('%6.0f',(ADSmid(end,i)))};
% text(D2(end)+plast,ADSmid(end,i),strl,'FontSize',ftag)
% %-----
% % z=ma(ADSmid(:,i),10);
% % strl2(1)={'Last'};
% % strl2(2)={'MA(10)'};
% % strl2(3)={sprintf('%6.0f',(z(end)))};
% % text(D(end)+plast,-ADSmid(end,i),strl2,'FontSize',ftag)
% % clear z
% %-----
% % imax = find(max(ADSmid(53:end,i)) == ADSmid(53:end,i));imax=imax(end);
% % strm(1)={sprintf('Max = %6.0f',ADSmid(imax,i))};
% % strm(2)={datestr(D2(imax))};
% % strm(3)={'\downarrow'};
% % text(D2(imax)-4,ADSmid(imax,i)+1.9*pmax*ADSmid(imax,i),strm,'FontSize',ftag,'VerticalAlignment','middle')
% % %-----
% % imin = find(min(ADSmid(:,i)) == ADSmid(:,i));imin=imin(end);
% % strm(1)={'\uparrow'};
% % strm(2)={sprintf('Min = %6.0f',ADSmid(imin,i))};
% % strm(3)={datestr(D(imin))};
% % text(D(imin)-4,(ADSmid(imin,i)+1.6*pmax*ADSmid(imin,i)),strm,'FontSize',ftag,'VerticalAlignment','middle')
% 
% 
% 
% %245
% subplot(2,4,5),plot(D2,ADCmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
% xlabel('Adv/Decl Net Cumulative Line','FontSize',fvert,'FontWeight','bold')
% set(gca,'XTick',xl,'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl,'dd-mmm-yy'))%display as dates
% axis([D2(1,1) D2(end,1)+30 min(ADCmid(53:end,i))-1.5*plim*abs(min(ADCmid(53:end,i))) max(ADCmid(53:end,i))+plim*max(ADCmid(53:end,i))]) 
% %-----
% strl(1)={'Last'};
% strl(2)={sprintf('%6.0f',(ADCmid(end,i)))};
% text(D2(end)+plast,ADCmid(end,i),strl,'FontSize',ftag)
% %-----
% % imax = find(max(ADCmid(53:end,i)) == ADCmid(53:end,i));imax=imax(end);
% % strm(1)={sprintf('Max = %6.0f',ADCmid(imax,i))};
% % strm(2)={datestr(D2(imax))};
% % strm(3)={'\downarrow'};
% % text(D2(imax)-4,ADCmid(imax,i)+1.7*pmax*ADCmid(imax,i),strm,'FontSize',ftag,'VerticalAlignment','middle')
% %-----
% % imin = find(min(ADCmid(:,i)) == ADCmid(:,i));imin=imin(end);
% % strm(1)={'\uparrow'};
% % strm(2)={sprintf('Min = %6.2f',ADCmid(imin,i))};
% % strm(3)={datestr(D(imin))};
% % text(D(imin),(ADCmid(imin,i)-pmax*ADCmid(imin,i)),strm,'FontSize',7,'VerticalAlignment','middle')
     
% 242    
subplot(2,3,1),plot(D2,HPmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Highs in 52 Weeks','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) %fix axis limits
%axis([D(1,1) D(end,1)+30 0 max(HPmid(:,i))+plim*max(HPmid(:,i))]) %fix axis limits
%-----
strl(1)={'Last'};%tag for last value
strl(2)={sprintf('%6.1f%%',(HPmid(end,i)))};
text(D2(end)+plast,HPmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(HPmid(53:end,i)) == HPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',HPmid(imax,i))};
% strm(2)={datestr(D2(imax))};
% strm(3)={'\downarrow'};
% text(D2(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')
% %text(D(imax)-4,HPmid(imax,i)+pmax*HPmid(imax,i),strm,'FontSize',ftag,'VerticalAlignment','middle')



%246
subplot(2,3,4),plot(D2,LPmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Lows in 52 Weeks','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl2,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl2,'dd-mmm-yy'))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(LPmid(end,i)))};
text(D2(end)+plast,LPmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(LPmid(53:end,i)) == LPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',LPmid(imax,i))};
% strm(2)={datestr(D2(imax))};
% strm(3)={'\downarrow'};
% text(D2(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')


%243
subplot(2,3,2),plot(D3,MP50Pmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Above 13 Weeks MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
axis([D3(1,1) D3(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MP50Pmid(end,i)))};
text(D3(end)+plast,MP50Pmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(MP50Pmid(53:end,i)) == MP50Pmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MP50Pmid(imax,i))};
% strm(2)={datestr(D3(imax))};
% strm(3)={'\downarrow'};
% text(D3(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')


%247
subplot(2,3,5),plot(D3,MM50Pmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Below 13 Weeks MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl3,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl3,'dd-mmm-yy'))%display as dates
axis([D3(1,1) D3(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MM50Pmid(end,i)))};
text(D3(end)+plast,102,strl,'FontSize',ftag)
%text(D(end)+plast,MM50Pmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(MM50Pmid(53:end,i)) == MM50Pmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MM50Pmid(imax,i))};
% strm(2)={datestr(D3(imax))};
% strm(3)={'\downarrow'};
% text(D3(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')

%244
subplot(2,3,3),plot(D4,MP200Pmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Above 30 Weeks MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
axis([D4(1,1) D4(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MP200Pmid(end,i)))};
text(D4(end)-plast,MP200Pmid(end,i)-9,strl,'FontSize',ftag)
%-----
% imax = find(max(MP200Pmid(53:end,i)) == MP200Pmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MP200Pmid(imax,i))};
% strm(2)={datestr(D4(imax))};
% strm(3)={'\downarrow'};
% text(D4(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle','HorizontalAlignment','left')


%248
subplot(2,3,6),plot(D4,MM200Pmid(53:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Below 30 Weeks MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl4,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl4,'dd-mmm-yy'))%display as dates
axis([D4(1,1) D4(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MM200Pmid(end,i)))};
text(D4(end)-plast,MM200Pmid(end,i)-8,strl,'FontSize',ftag)
%-----
% % imax = find(max(MM200Pmid(53:end,i)) == MM200Pmid(53:end,i));imax=imax(end);
% % strm(1)={sprintf('Max = %6.1f%%',MM200Pmid(imax,i))};
% % strm(2)={datestr(D4(imax))};
% % strm(3)={'\downarrow'};
% % text(D4(imax)-3,110,strm,'FontSize',ftag,'VerticalAlignment','middle','HorizontalAlignment','left')
% % %***************SECTOR HEADER*******************************************************************
text(D(1,1)-700,-27,mid2{i,1},'FontSize',12,'FontWeight','bold')
clear imax str* 
pdn=sprintf('database/sector_pdf/%s-%s_5',sectype,enew);
if i==1
     mkdir(pdn);
end


set(gcf,'PaperType','usletter');
set(gcf,'PaperOrientation','landscape');
set(gcf, 'PaperPosition', [-1.6 1 13.75 6]);
print(gcf,'-dpdf',sprintf('%s/%s_%s',pdn,mid2{i,1},enew));

if emailys2==1,SEG('erica.domingos@gmail.com',sprintf('%s_%s',mid2{i,1},enew),sprintf('%s/%s_%s.pdf',pdn,mid2{i,1},enew));
end

end
clear i
%movefile(feed,pdn)
out='Charts created!';