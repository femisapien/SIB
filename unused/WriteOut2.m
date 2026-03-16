function out=WriteOut2(dir,type,dt)
%writes XLSX output from matlab file after running technical reports

cd(dir)
fname=strcat(strcat(strcat(type,'-Reports-for-'),dt),'.mat');
load(fname)
oname=strcat('C:\101510\selected','-',dt,'.xlsx');



if size(A_WEEKLY,1)< 200
    xlswrite(oname,scount,'m1','A1');
    xlswrite(oname,StockNames,'m1','B1');
    xlswrite(oname,sclass,'m1','C1');
    xlswrite(oname,repmat(datenum(edate)-693960,length(A_WEEKLY),1),'m1','D1');
    xlswrite(oname,A_WEEKLY(:,1:2),'m1','F1');
    
%     xlswrite('C:\101510\selected.xlsx',B_LONG,'longs','A1');
%     xlswrite('C:\101510\selected.xlsx',C_SHORT,'shorts','A1');
%     xlswrite('C:\101510\selected.xlsx',D_BREAKS,'breaks','A1');
else
    xlswrite('C:\101510\stocks.xlsx',A_WEEKLY,'weekly','A1');
    xlswrite('C:\101510\stocks.xlsx',B_LONG,'longs','A1');
    xlswrite('C:\101510\stocks.xlsx',C_SHORT,'shorts','A1');
    xlswrite('C:\101510\stocks.xlsx',D_BREAKS,'breaks','A1');
    xlswrite('C:\101510\stocks.xlsx',G_AD,'acc_dist','A1');
    xlswrite('C:\101510\stocks.xlsx',J_TSS,'tss','A1');
    xlswrite('C:\101510\stocks.xlsx',E_GAPS,'gaps','A1');
end

out=1;