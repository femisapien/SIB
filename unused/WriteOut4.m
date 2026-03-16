function out=WriteOut4(dir,type,dt)
%writes XLSX output from matlab file after running technical reports

cd(dir)
fname=strcat(strcat(strcat(type,'-Reports-for-'),dt),'.mat');
load(fname)
oname=strcat('C:\101510\MM','-',dt,'.xlsx');



if size(A_WEEKLY,1)< 50
    xlswrite(oname,scount,'m1','A1');
    xlswrite(oname,StockNames,'m1','B1');
    xlswrite(oname,sclass,'m1','C1');
    xlswrite(oname,repmat(datenum(edate)-693960,length(A_WEEKLY),1),'m1','D1');
    xlswrite(oname,A_WEEKLY(:,1:2),'m1','F1');
    

else
    xlswrite('C:\101510\MM.xlsx',A_WEEKLY,'weekly','A1');
    xlswrite('C:\101510\MM.xlsx',B_LONG,'longs','A1');
    xlswrite('C:\101510\MM.xlsx',C_SHORT,'shorts','A1');
    xlswrite('C:\101510\MM.xlsx',D_BREAKS,'breaks','A1');
    xlswrite('C:\101510\MM.xlsx',N_BREAKSr,'breaksr','A1');
    xlswrite('C:\101510\MM.xlsx',G_AD,'acc_dist','A1');
    
end

out=1;