function out=WriteOut3(dir,type,dt)
%writes XLSX output from matlab file after running technical reports

cd(dir)
fname=strcat(strcat(strcat(type,'-Reports-for-'),dt),'.mat');
load(fname)
oname=strcat('C:\101510\SS','-',dt,'.xlsx');



if size(A_WEEKLY,1)< 50
    xlswrite(oname,scount,'m1','A1');
    xlswrite(oname,StockNames,'m1','B1');
    xlswrite(oname,sclass,'m1','C1');
    xlswrite(oname,repmat(datenum(edate)-693960,length(A_WEEKLY),1),'m1','D1');
    xlswrite(oname,A_WEEKLY(:,1:2),'m1','F1');
    

else
    xlswrite('C:\101510\SS2.xlsx',A_WEEKLY,'weekly','A1');
    xlswrite('C:\101510\SS2.xlsx',L_DROP,'fast_drop','A1');
    xlswrite('C:\101510\SS2.xlsx',S_RISE,'short_rise','A1');
    xlswrite('C:\101510\SS2.xlsx',D_BREAKS,'breaks','A1');
    xlswrite('C:\101510\SS2.xlsx',E_BREAKSr,'breaksr','A1');
    xlswrite('C:\101510\SS2.xlsx',G_AD,'acc_dist','A1');
    xlswrite('C:\101510\SS2.xlsx',H_M2,'model_2','A1');
    xlswrite('C:\101510\SS2.xlsx',J_HL,'highs_lows','A1');
    xlswrite('C:\101510\SS2.xlsx',I_MA_SIG,'MA_50D_SIG','A1');
    
end

out=1;