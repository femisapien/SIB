function out=EZUpdate5(seclistpath,savepath,s,e,emailys,datatype)

%out=EZUpdate2('C:/Users/Lorenzo/Documents/MATLAB/workhorse/WorkHorseList.mat','C:/Users/Lorenzo/Documents/MATLAB/workhorse/WHStocks',729756,today-1,1,'dos');
% s=today;
% e=today;
% emailys=1;
% seclistpath='C:/Users/Lorenzo/Documents/MATLAB/database/WorkHorseList.mat';
% seclistvarname=[];
% savepath='C:/Users/Lorenzo/Documents/MATLAB/database/Stocks'
%datatype='dis';

load(seclistpath);
seclistvarname=StockNames;

s=datestr(s);
e=datestr(e);
tic
c=bloomberg;
if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
BBGDATA = fetch(c,seclistvarname,'GETDATA', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'});
close(c)
clear c
dates=datenum(e)*ones(size(BBGDATA.PX_LAST,1),1);
BBGDATA=num2cell(cell2mat([dates struct2cell(BBGDATA)']),2)';
save(sprintf('%s-START%s-END%s.mat',savepath,s,e))
duration=toc


if emailys==1
tit=sprintf('Update for %s-%s done!',datestr(date),sprintf('%s-START%s-END%s.mat',savepath,s,e));
duration=duration/60;
msg=sprintf('Update download took %s minutes',num2str(duration));
att=[];
SEG('erica.domingos@gmail.com',tit,msg,att);
end
out='Historical Data Update: done!';