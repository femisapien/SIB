load database\lists\StockList100509
TSS= [I_RET(:,2:3) ... %Returns                                       01-02
      A_WEEKLY(:,1:8) ...% scores                                     03-10
      B_LONG(:,12) ... %rsi                                              11
      double(B_LONG(:,9)==1) ... %hot long                               12
      B_LONG(:,10) ... %fast drop                                        13             
      double(C_SHORT(:,9)==1) ... %hot short                             14
      C_SHORT(:,10) ... %fast rise                                       15
      D_BREAKS(:,10:11) ... %volume and volatility                    16-17  
      double(D_BREAKS(:,12)==(datenum(e)-693960)) ... %breakout 260      18
      double(D_BREAKS(:,13)==(datenum(e)-693960)) ... %breakdown 260     19
      double(D_BREAKS(:,14)==(datenum(e)-693960)) ... %breakout 80       20
      double(D_BREAKS(:,15)==(datenum(e)-693960)) ... %breakdown 80      21
      double(D_BREAKS(:,16)==(datenum(e)-693960)) ... %breakdown 80      22
      double(D_BREAKS(:,17)==(datenum(e)-693960)) ... %breakdown 80      23
      G_AD(:,[9 11])]; %original acculumations and distributions      24-25   
  
  TSSU1=repmat(US,1,size(TSS,2)).*TSS;%US listed
  TSSN1=repmat(NUS,1,size(TSS,2)).*TSS;%NON US listed
  
  TSSU=[nanmean(TSSU1(:,1:11)) nansum(TSSU1(:,12:15)) nanmean(TSSU1(:,16:17)) nansum(TSSU1(:,18:23)) nanmean(TSSU1(:,24:25))];
  TSSN=[nanmean(TSSN1(:,1:11)) nansum(TSSN1(:,12:15)) nanmean(TSSN1(:,16:17)) nansum(TSSN1(:,18:23)) nanmean(TSSN1(:,24:25))];
  
  TSSU=TSSU';
  TSSN=TSSN';
  TSSF=[TSSU TSSN];
  
  
  
  