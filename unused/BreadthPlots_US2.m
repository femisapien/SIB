function out=BreadthPlots(sectype,enew,emailys2)
feed=sprintf('%s_breadth_%s_D_US.mat',sectype,enew);
feed=strcat('database\sector_pdf\',feed);
load(feed)
disp('Breadth Data Loaded!')
%plot construction
%  ----------     ----------     ----------     ----------
%  |  241   |     |  242   |     |  243   |     |  244   |
%  |  NEW   |     |  NEW   |     | ISSUES |     | ISSUES |
%  |  HIGHS |     |  HIGHS |     | ABOVE  |     | ABOVE  |
%  |  65    |     |  52    |     | MA 50  |     | MA 200 |
%  |  DAYS  |     |  WEEKS |     |  DAYS  |     |  DAYS  |
%  ----------     ----------     ----------     ----------  
%  ----------     ----------     ----------     ----------
%  |  245   |     |  246   |     |  247   |     |  248   |
%  |  NEWS  |     |  NEW   |     | ISSUES |     | ISSUES |
%  |  LOWS  |     |  LOWS  |     | BELOW  |     | BELOW  |
%  |  65    |     |  52    |     | MA 50  |     | MA 200 |
%  |  DAYS  |     |  WEEKS |     |  DAYS  |     |  DAYS  |
%  ----------     ----------     ----------     ----------  

clear mid2
%midsector(main(:,1)==0)=[];
w=tabulate(midsector);
w=sortrows(w,[1]);
w(:,3)=[];
w2={'All Stocks' sum(cell2mat(w(:,2)))};

w(end+1,:)=w2;

for i=1:size(w,1),mid2{i,1}=strcat(w{i,1},' - ',num2str(w{i,2}),' Stocks');end,clear i
clear w

clear  StockNames midsector p q x ycut upsmid out mid BBGDATA H L R *all MM200 MM50 MP200 MP50 MP50S* MP200S* MM50S* MM200S* 
for i=1:size(mid2,1)

xl=D(end,1):-240:D(1,1);%create date label
xl=xl';%transform in column vector
xl=sortrows(xl);%sort ascending

D2=D(253:end,1);
xl2=D2(end,1):-120:D2(1,1);
xl2=xl2';%transform in column vector
xl2=sortrows(xl2);
% 
D3=D(253:end,1);
xl3=D3(end,1):-180:D3(1,1);
xl3=xl3';%transform in column vector
xl3=sortrows(xl3);

D4=D(253:end,1);
xl4=D4(end,1):-180:D4(1,1);
xl4=xl4';%transform in column vector
xl4=sortrows(xl4);     

% for i=1:2:size(mid2,1)-1
plast=45;%position of last value, relative to y-axis
pmax=0.075;%position of max value (and min in case of a/d net) relative to x and y axis
plim=0.025;%parameter to fix y-axis
fvert=5;%font of y-label
ftag=4;%font for tags (last, max, min)
flabel=4;
%i=3;%sector numbr, according to list mid2. for tests


     
% 242    
subplot(2,4,1),plot(D2,HPmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Highs in 65 Days','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl2))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) %fix axis limits
%axis([D(1,1) D(end,1)+30 0 max(HPmid(:,i))+plim*max(HPmid(:,i))]) %fix axis limits
%-----
strl(1)={'Last'};%tag for last value
strl(2)={sprintf('%6.1f%%',(HPmid(end,i)))};
text(D2(end)+plast,HPmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(HPmid(53:end,i)) == HPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',HPmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D2(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')
%text(D(imax)-4,HPmid(imax,i)+pmax*HPmid(imax,i),strm,'FontSize',ftag,'VerticalAlignment','middle')

subplot(2,4,2),plot(D2,HPmid2(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Highs in 52 Weeks','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl2))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) %fix axis limits
%axis([D(1,1) D(end,1)+30 0 max(HPmid(:,i))+plim*max(HPmid(:,i))]) %fix axis limits
%-----
strl(1)={'Last'};%tag for last value
strl(2)={sprintf('%6.1f%%',(HPmid2(end,i)))};
text(D2(end)+plast,HPmid2(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(HPmid(53:end,i)) == HPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',HPmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D2(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')
%text(D(imax)-4,HPmid(imax,i)+pmax*HPmid(imax,i),strm,'FontSize',ftag,'VerticalAlignment','middle')


%246
subplot(2,4,5),plot(D2,LPmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Lows in 65 Days','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl,'dd-mmm-yy'))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(LPmid(end,i)))};
text(D2(end)+plast,LPmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(LPmid(53:end,i)) == LPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',LPmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')


%246
subplot(2,4,6),plot(D2,LPmid2(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% of New Lows in 52 Weeks','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl,'dd-mmm-yy'))%display as dates
axis([D2(1,1) D2(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(LPmid2(end,i)))};
text(D2(end)+plast,LPmid2(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(LPmid(53:end,i)) == LPmid(53:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',LPmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')


%243
subplot(2,4,3),plot(D3,MP50Pmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Above 50 Days MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
axis([D3(1,1) D3(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MP50Pmid(end,i)))};
text(D2(end)+plast,MP50Pmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(MP50Pmid(14:end,i)) == MP50Pmid(14:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MP50Pmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D3(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')


%247
subplot(2,4,7),plot(D3,MM50Pmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Below 50 Days MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl,'dd-mmm-yy'))%display as dates
axis([D3(1,1) D3(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MM50Pmid(end,i)))};
text(D3(end)+plast,102,strl,'FontSize',ftag)
%text(D(end)+plast,MM50Pmid(end,i),strl,'FontSize',ftag)
%-----
% imax = find(max(MM50Pmid(14:end,i)) == MM50Pmid(14:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MM50Pmid(imax,i))};
% strm(2)={datestr(D(imax))};
% strm(3)={'\downarrow'};
% text(D3(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle')

%244
subplot(2,4,4),plot(D4,MP200Pmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Above 200 Days MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',[],'FontSize',flabel)%fix labels
% set(gca,'XTickLabel',datestr(xl))%display as dates
axis([D4(1,1) D4(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MP200Pmid(end,i)))};
text(-2,MP200Pmid(end,i)-8,strl,'FontSize',ftag)
%text(D(end)-plast,MP200Pmid(end,i)-7,strl,'FontSize',ftag)
%-----
% imax = find(max(MP200Pmid(101:end,i)) == MP200Pmid(101:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MP200Pmid(imax,i))};
% strm(2)={datestr(D4(imax))};
% strm(3)={'\downarrow'};
% text(D4(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle','HorizontalAlignment','left')
% 

%248
subplot(2,4,8),plot(D4,MM200Pmid(253:end,i))%,title(mid2{1,1},'FontSize',8,'FontWeight','bold')
xlabel('% Issues Below 200 Days MA','FontSize',fvert,'FontWeight','bold')
set(gca,'XTick',xl4,'FontSize',flabel)%fix labels
set(gca,'XTickLabel',datestr(xl4,'dd-mmm-yy'))%display as dates
axis([D4(1,1) D4(end,1)+30 0 100]) 
%-----
strl(1)={'Last'};
strl(2)={sprintf('%6.1f%%',(MM200Pmid(end,i)))};
text(D4(end)-plast,MM200Pmid(end,i)-8,strl,'FontSize',ftag)
%-----
% imax = find(max(MM200Pmid(101:end,i)) == MM200Pmid(101:end,i));imax=imax(end);
% strm(1)={sprintf('Max = %6.1f%%',MM200Pmid(imax,i))};
% strm(2)={datestr(D4(imax))};
% strm(3)={'\downarrow'};
% text(D4(imax)-4,110,strm,'FontSize',ftag,'VerticalAlignment','middle','HorizontalAlignment','left')
% %***************SECTOR HEADER*******************************************************************
text(D(1,1)-500,-27,mid2{i,1},'FontSize',12,'FontWeight','bold')

clear imax str* 
pdn=sprintf('database/sector_pdf/%s-%s_D_US',sectype,enew);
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