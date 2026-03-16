function [xSpiltStats, xNameLegend]=xSplitter(vH1,adr_filter, ...
    adr_set,country_filter,country_list,country_set,name_splitter)
%xSplitter
%data
%level
%splitter

% adr_filter=1;
% country_filter=1;
% country_set=38;
% name_splitter=sec;%stupid manual thing. Have to know country numbers

%ADR filter
if adr_filter==1
adr=find(adr_set==0);
dates=vH1(:,1);
vH1(:,1)=[];
vH1(:,adr)=[];
vH1=[dates vH1];
name_splitter(adr,:)=[];
if country_filter==1
c_exadr=country_list;
c_exadr(adr,:)=[];
end
clear dates adr
else
    disp('ADR Filter not used.')
    
end

%country filter
if country_filter==1
    [ucountry, ucp, ucc]=unique(c_exadr);
    clear ucp
    ucc2=ucc;
    ucc2=find(double(ismember(ucc2,country_set))==1);
    dates=vH1(:,1);
    vH1(:,1)=[];
    vH1=vH1(:,ucc2);
    vH1=[dates vH1];
    name_splitter=name_splitter(ucc2,:);
    clear ucc ucountry ucc2 dates
else 
    disp('Country Filter not used.')

end
    

[ulist, up, uc]=unique(name_splitter);
clear up
ulistc=1:1:length(ulist);
ulistc=ulistc';
for i=1:length(ulistc)
    tvH1=vH1(:,2:end);%cut date vector
ind=find(uc==ulistc(i,1));
IC(i,1)=length(ind);
tvH1=tvH1(:,ind);
tvH1=[vH1(:,1) tvH1];
rH1=xRatio(tvH1);
RH1{i,1}=rH1;
clear tvH1 ind rH1
end
disp('Name filtering complete.')
RH1=[xRatio(vH1);RH1];%all stocks data
pind=length(vH1)-1;
IC=[pind; IC];%all stocks count
ulist=['.All Stocks';ulist];%all stocks label

clear i  pind uc ulistc

xNameList=ulist;
xNameCount=IC;
for i=1:length(xNameCount)
    if xNameCount(i,1)==1, lp='Stock';else lp='Stocks';end
    xNameLegend{i,1}=strcat(xNameList{i,1},{' '},'-',{' '},num2str(xNameCount(i,1)),{' '},lp);
    clear lp
end
clear i xNameList xNameCount ulist IC

xSpiltStats=RH1;