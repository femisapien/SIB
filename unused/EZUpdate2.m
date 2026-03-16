function out=EZUpdate2(seclistpath,savepath,s,e,emailys,datatype)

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
% BBGDATA= fetch(c,seclistvarname, 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, s, e,datatype);
% 
% close(c)
% clear c


c=bloomberg;
BBGDATA1 = fetch(c,seclistvarname,'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, s, e,datatype);
BBGDATA2 = fetch(c,seclistvarname,'HISTORY',{'PX_LAST';'PX_VOLUME';'PX_OPEN'}, s, e,datatype);
close(c)
clear c



for i=1:size(BBGDATA1,2)
    temp1=BBGDATA1{1,i};
    temp2=BBGDATA2{1,i};
    [a0 a1 a2]=intersect(temp1(:,1),temp2(:,1));
    if size(temp1,2)~=1
    temp1=[temp1(a1,:) temp2(a2,4)];
    end
    BBGDATAi{1,i}=temp1;
    clear temp* a0 a1 a2
    disp(i)
end
clear i BBGDATA1 BBGDATA2

% new 2022: convert dates to datenum
for i=1:size(BBGDATAi,2)
    temp=BBGDATA1{1,i};
    td=temp(:,1);
    td=datenum(td);
    temp=temp(:,2:end);
    temp=cell2mat(temp);
    temp=[td temp];
    BBGDATA{1,i}=temp;
    clear temp* td
    disp(i)
end

clear i BBGDATAi

save(sprintf('%s-START%s-END%s.mat',savepath,s,e))
duration=toc;

if emailys==1
tit=sprintf('Update for %s-%s done!',datestr(date),sprintf('%s-START%s-END%s.mat',savepath,s,e));
duration=duration/60;
msg=sprintf('Update download took %s minutes',num2str(duration));
att=[];
SEG('erica.domingos@gmail.com',tit,msg,att);
end
out='Historical Data Update: done!';