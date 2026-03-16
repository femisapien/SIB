function [A_WEEKLY,B_LONG,C_SHORT,D_BREAKS,E_GAPS,F_RSIS,G_AD,H_M3,I_RET,J_TSS,K_M3c,L_M2ic]=MakeReportsThin12i2L3H(ifile,sectype,upto,savequestion)
ipath='';
ipath2=sprintf('%s%s%s.mat',ipath,ifile,upto);
load(ipath2)
disp('Data Loaded')

disp('RSI Report Running')
[longaux, B_LONG, shortaux, C_SHORT,pLS]=RSIreportH(BBGDATA);
%if RSI is NaN (result of new trick of putting 1 in old series), them make
%it zero
B_LONG((isnan(B_LONG(:,12))),12)=0;
C_SHORT((isnan(C_SHORT(:,12))),12)=0;
disp('RSI Report Done')
xyz=100;
disp('Model 2 Report Running')
if size(BBGDATA,2)>xyz
[m2i, m2l, rsi_wm, m2i_spec]=M2ReportH(BBGDATA);
F_RSIS=rsi_wm;
L_M2ic=m2i_spec;
else F_RSIS=0;L_M2ic=0;
end
disp('Model 2 Report Done')

disp('Weekly Report Running')
[repauxcell, repauxmatrix, A_WEEKLY, signsBS]=WeeklyReport(BBGDATA);
disp('Weekly Report Done')
A_WEEKLY=A_WEEKLY(:,[7 11]);A_WEEKLY=cell2mat(A_WEEKLY);

disp('Range Report Running')
[range,E_GAPS]=RangeReport(BBGDATA);
range=range(:,[3 6 9]);range=cell2mat(range);
disp('Range Report Done')


disp('Breakouts Report Running')
if size(BBGDATA,2)>xyz
D_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80) HLReport(BBGDATA,260) HLReport(BBGDATA,80)];
else D_BREAKS=[BreaksReport2(BBGDATA,260) BreaksReport2(BBGDATA,80)];
end

D_BREAKS(:,[2 4 6 8])=[];
breakpoints=double(ismember(D_BREAKS,[(datenum(upto)-693960)-4,datenum(upto-693960)]));
disp('Breakouts Report Done')


disp('Accumulation/Distribution Report Running')
if size(BBGDATA,2)>xyz
[ADD,MDD]=DDReport(BBGDATA);
G_AD=[ADD MDD];
else G_AD=0;
end
disp('Accumulation/Distribution Report Done')


disp('Model 3 Report Running')
if size(BBGDATA,2)>xyz
    range1=5;range2=30;
    tol1=1;tol2=1;
    cp=20;
    mp1=3;mp2=20;
    f=0.75;
    mp=13;
    dp=5;
    bp=3;bl=8;
    sigma=2;
    dcc=7;
    w1=1;w2=1.5;w3=1;w4=1;w5=1.5;
    [m3o, m3c]=Model3ReportN(BBGDATA,range1,range2,tol1,tol2,cp,mp1,mp2,f,mp,dp,bp,bl,sigma,dcc,w1,w2,w3,w4,w5);
    H_M3=m3o;
    K_M3c=m3c;
else 
    range1=5;range2=30;
    tol1=1;tol2=1;
    cp=20;
    mp1=3;mp2=20;
    f=0.75;
    mp=13;
    dp=5;
    bp=3;bl=8;
    sigma=2;
    dcc=7;
    w1=1.375;
    w3=1.375;
    w4=1.375;
    w5=1.875;
    m3o=Model3Report2N(BBGDATA,range1,range2,tol1,tol2,cp,mp1,mp2,f,mp,dp,bp,bl,sigma,dcc,w1,w3,w4,w5);
    H_M3=m3o;
    K_M3c=0;
end
disp('Model 3 Report Done')
 

for i=1:size(BBGDATA,2),nwr(i,:)=NWR(BBGDATA{1,i}(:,4),BBGDATA{1,i}(:,5),7);end, clear i

a_bs=[breakpoints(:,1)+signsBS(:,1)+pLS(:,1)./2   breakpoints(:,2)+signsBS(:,2)+pLS(:,2)./2];
a_bs=[min(a_bs(:,1),6) min(a_bs(:,2),6)]; 
if size(BBGDATA,2)>xyz
bs_block=[a_bs m2i m2l m3o];
else bs_block=[a_bs m3o];
end
if weekday(today)~=6&&size(BBGDATA,2)>xyz
A_WEEKLY=[bs_block A_WEEKLY nwr F_RSIS];
else 
A_WEEKLY=[bs_block A_WEEKLY nwr];
end
B_LONG=[bs_block B_LONG];
C_SHORT=[bs_block C_SHORT];
D_BREAKS=[bs_block range D_BREAKS];
if size(BBGDATA,2)>xyz
G_AD=[bs_block G_AD];
else G_AD=0;
end

disp('Return Report Running')
[out1,I_RET]=RetReport(BBGDATA,2009,upto);


if size(BBGDATA,2)>xyz
    J_TSS=TSSReportH(A_WEEKLY,B_LONG,C_SHORT,D_BREAKS,G_AD,I_RET,upto);
else
    J_TSS=0;
end
disp('Return Report Done')

clear BBGDATA
if savequestion==1
    a=cd;
    
%     if isempty(findstr(a,'lists'))==0
%         cd ../..
%     end
    
    if isempty(findstr(a,'database'))==0
        cd ../.
    end
    clear a xyz w* tol1 tol2 signsBS shortaux rsi_wm  repauxmatrix repauxcell range2 range1 range pLS out1 nwr mp2 mp1 ...
          mp m3o m3c m2l m2i_spec m2i longaux ipath2 ipath f dp dcc cp bs_block breakpoints bp bl a_bs ADD
    
save(sprintf('reports/%s-Reports-for-%s.mat',sectype,upto));
end
disp('Report Saved')

