function out=xGenPlots(sDLeg,sDH1,sDH2,sDMA1a,sDMA2a,sDL1,sDL2,sDMA1b,sDMA2b,cutoff,xstep,enew,period,region)
% cutoff=735600;
ylimit=50;
% xstep=150;
% enew='20151023';
% period='Daily';
% region='World';
for i=1:length(sDH1)
    close(gcf)
    
    temp1=sDH1{i,1};
    temp1(find(temp1(:,1)<cutoff),:)=[];
    temp1=[temp1(:,1) 100*temp1(:,4)];
    tdates1=datetime(temp1(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g1=subplot(2,4,1);
    plot(g1,tdates1,temp1(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g1,'\fontsize{7}% of New Highs in 65 Days')
    l1=text(temp1(end,1),temp1(end,2),sprintf(' %.0f%%',temp1(end,2)));
    set(l1,'FontSize',5);
    xlim(g1,[temp1(1,1) temp1(end,1)])
    m1=max(temp1(:,2));
    yl1=max(ylimit,m1+5);
    ylim(g1,[0 yl1])
    set(gca,'XTick',[temp1(1,1):xstep:temp1(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp1(1,1):xstep:temp1(end,1)],'dd-mmm-yy'))
    
    
    grid on
    
    temp2=sDH2{i,1};
    temp2(find(temp2(:,1)<cutoff),:)=[];
    temp2=[temp2(:,1) 100*temp2(:,4)];
    tdates2=datetime(temp2(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g2=subplot(2,4,2);
    plot(g2,tdates2,temp2(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g2,'\fontsize{7}% of New Highs in 52 Weeks')
    l2=text(temp2(end,1),temp2(end,2),sprintf(' %.0f%%',temp2(end,2)));
    set(l2,'FontSize',5);
    xlim(g2,[temp2(1,1) temp2(end,1)])
    m2=max(temp2(:,2));
    yl2=max(ylimit,m2+5);
    ylim(g2,[0 yl2])
    set(gca,'XTick',[temp2(1,1):xstep:temp2(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp2(1,1):xstep:temp2(end,1)],'dd-mmm-yy'))
    grid on
    
    temp3=sDMA1a{i,1};
    temp3(find(temp3(:,1)<cutoff),:)=[];
    temp3=[temp3(:,1) 100*temp3(:,4)];
    tdates3=datetime(temp3(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g3=subplot(2,4,3);
    plot(g3,tdates3,temp3(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g3,'\fontsize{7}% of Securities Above 50 Days MA')
    l3=text(temp3(end,1),temp3(end,2),sprintf(' %.0f%%',temp3(end,2)));
    set(l3,'FontSize',5);
    xlim(g3,[temp3(1,1) temp3(end,1)])
    ylim(g3,[0 100])
    set(gca,'XTick',[temp3(1,1):xstep:temp3(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp3(1,1):xstep:temp3(end,1)],'dd-mmm-yy'))
    grid on
    
    temp4=sDMA2a{i,1};
    temp4(find(temp4(:,1)<cutoff),:)=[];
    temp4=[temp4(:,1) 100*temp4(:,4)];
    tdates4=datetime(temp4(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g4=subplot(2,4,4);
    plot(g4,tdates4,temp4(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g4,'\fontsize{7}% of Securities Above 200 Days MA')
    l4=text(temp4(end,1),temp4(end,2),sprintf(' %.0f%%',temp4(end,2)));
    set(l4,'FontSize',5);
    xlim(g4,[temp4(1,1) temp4(end,1)])
    ylim(g4,[0 100])
    set(gca,'XTick',[temp4(1,1):xstep:temp4(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp4(1,1):xstep:temp4(end,1)],'dd-mmm-yy'))
    grid on
    
    temp5=sDL1{i,1};
    temp5(find(temp5(:,1)<cutoff),:)=[];
    temp5=[temp5(:,1) 100*temp5(:,4)];
    tdates5=datetime(temp5(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g5=subplot(2,4,5);
    plot(g5,tdates5,temp5(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g5,'\fontsize{7}% of New Lows in 65 Days')
    l5=text(temp5(end,1),temp5(end,2),sprintf(' %.0f%%',temp5(end,2)));
    set(l5,'FontSize',5);
    xlim(g5,[temp5(1,1) temp5(end,1)])
    m5=max(temp5(:,2));
    yl5=max(ylimit,m5+5);
    ylim(g5,[0 yl5])
    set(gca,'XTick',[temp5(1,1):xstep:temp5(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp5(1,1):xstep:temp5(end,1)],'dd-mmm-yy'))
    grid on
    
    temp6=sDL2{i,1};
    temp6(find(temp6(:,1)<cutoff),:)=[];
    temp6=[temp6(:,1) 100*temp6(:,4)];
    tdates6=datetime(temp6(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g6=subplot(2,4,6);
    plot(g6,tdates6,temp6(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g6,'\fontsize{7}% of New Lows in 52 Weeks')
    l6=text(temp6(end,1),temp6(end,2),sprintf(' %.0f%%',temp6(end,2)));
    set(l6,'FontSize',5);
    xlim(g6,[temp6(1,1) temp6(end,1)])
    m6=max(temp6(:,2));
    yl6=max(ylimit,m6+5);
    ylim(g6,[0 yl6])
    set(gca,'XTick',[temp6(1,1):xstep:temp6(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp6(1,1):xstep:temp6(end,1)],'dd-mmm-yy'))
    grid on
    
    temp7=sDMA1b{i,1};
    temp7(find(temp7(:,1)<cutoff),:)=[];
    temp7=[temp7(:,1) 100*temp7(:,4)];
    tdates7=datetime(temp7(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g7=subplot(2,4,7);
    plot(g7,tdates7,temp7(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g7,'\fontsize{7}% of Securities Below 50 Days MA')
    l7=text(temp7(end,1),temp7(end,2),sprintf(' %.0f%%',temp7(end,2)));
    set(l7,'FontSize',5);
    xlim(g7,[temp7(1,1) temp7(end,1)])
    ylim(g7,[0 100])
    set(gca,'XTick',[temp7(1,1):xstep:temp7(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp7(1,1):xstep:temp7(end,1)],'dd-mmm-yy'))
    grid on
    
    temp8=sDMA2b{i,1};
    temp8(find(temp8(:,1)<cutoff),:)=[];
    temp8=[temp8(:,1) 100*temp8(:,4)];
    tdates8=datetime(temp8(:,1),'ConvertFrom','datenum','Format','dd/MM/yyyy');
    g8=subplot(2,4,8);
    plot(g8,tdates8,temp8(:,2),'DatetimeTickFormat','dd-MMM-yy')
    title(g8,'\fontsize{7}% of Securities Below 200 Days MA')
    l8=text(temp8(end,1),temp8(end,2),sprintf(' %.0f%%',temp8(end,2)));
    set(l8,'FontSize',5);
    xlim(g8,[temp8(1,1) temp8(end,1)])
    ylim(g8,[0 100])
    set(gca,'XTick',[temp8(1,1):xstep:temp8(end,1)] ,'FontSize',5)
    set(gca,'XTickLabel',datestr([temp8(1,1):xstep:temp8(end,1)],'dd-mmm-yy'))
    grid on
    ax1 = axes('Position',[0 0 1 1],'Visible','off');
    axes(ax1) % sets ax1 to current axes
    text(0.7,0,sDLeg{i,1},'FontSize',9)
   
    set(gcf,'PaperType','usletter');
    set(gcf,'PaperOrientation','landscape');
    set(gcf, 'PaperPosition', [-1.6 1 13.75 6]);
    
    
    pdir='C:/101510/plots/';
    dir=strcat(enew,period,region);
    ndir=(strcat(pdir,dir));
    if i==1,mkdir(ndir);end
    warning off
    cd(ndir)
    if i<10,ind=strcat('0',num2str(i));else ind=num2str(i);end
    print(gcf,'-dpdf',strcat(num2str(enew),'_page',ind));
    close(gcf)
%     disp(i)
    clear temp* tdates* g* ax1 ind l* yl1 yl2 yl5 yl6 m1 m2 m5 m6
end
fname=dir;
fname=strcat(ndir,'\',fname,'.pdf');

clear i 
cd('C:\Program Files (x86)\CoolUtils\PDF Combine\');
cmd=['PDFCombine.exe ' ndir '  ' fname ' -r'];
system(cmd);

  out=1;

     clear cutoff xstep ystep enew period  ylimit i region dir pdir ndir comname
   
