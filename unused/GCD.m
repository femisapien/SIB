function RHOS=GCD(sectype,listpath,mkpath,windows,sig,from,upto,ycut)
%generate correlation between sectors in our custom database
%
%    sectype = 'RStocks or 'ROtherSecs'
%    listpath= directory address for sector list. Zero if othersecs
%    mkpath = directory address for market cap list. Zero if othersecs
%    windows= vector with time windows to compute correlations. Include zero to get month to date
%         common: [0, 22, 65, 260]
%    significance level, in decimal form. Generally 0.1. To get everything put 1
%    from=initial date
%    upto=final date, put in saved file
%    ycut=days to cut from beginning

load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,from,upto))
disp(sprintf('Database for %s loaded.',sectype))





if ycut~=0
     for i=1:size(BBGDATA,2)
          temp=BBGDATA{1,i};
          temp(temp(:,1)<=ycut,:)=[];
          B2{1,i}=temp;
          clear temp
     end
     clear i
     clear BBGDATA
     BBGDATA=B2;
     clear B2 
end

%first step is to create a vector with all possible dates   
temp=BBGDATA{1,1};%do the first out of loop to facilitate accumulation
temp=temp(:,1);
t=unique(temp);
clear temp

%then do the others in loop
for i=2:size(BBGDATA,2),
    temp=BBGDATA{1,i};
    temp=temp(:,1);
    tt=unique(temp);
    t=[t;tt];
    t=unique(t);
    clear temp tt;
end
clear i
D=t;% D is the final vector with dates
clear t
disp('Vector of unique dates created.')


%traditional loop to calculate everything for all stocks
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    temp(isnan(temp(:,2)),:)=[];%take out nan's from last prices
    temp(:,3:end)=[];%get rid of unuseful columns: volume, high, low
    
    R=[temp(:,1) Returns(temp(:,2),1,2)];%compute returns for each stock
    
    %find series dates in unique dates. 
    [trash,LOC] = ismember(D,R(:,1));
    clear trash
    
    for j=1:size(LOC,1),%loop to fill existing dates with calculated values and non-existing with nan's
        if LOC(j)~=0,
            RR(j,i)=R(LOC(j),2);                     
        else
            RR(j,i)=NaN;         
        end;
    end;
    clear j
    clear LOC R
    %disp(i)
end
clear i
disp('Database uniformization done.')


%find days with less than 20% companies in the market
for i=1:size(BBGDATA,2)
     temp=BBGDATA{1,i};
     temp=temp(:,1);
     tt{i,1}=temp;
     clear temp
end
clear i
tt=cell2mat(tt);
tt=tabulate(tt);
tt=tt(:,1:2);
tt(tt(:,2)==0,:)=[];
tt=find(tt(:,2)<=0.2*size(BBGDATA,2));

%get rid of them
RR(tt,:)=[];

clear tt
disp('Strange days cleared.')

%nows sectype becomes important
if strcmp(sectype,'RStocks')==1
   load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/lists/%s.mat',listpath));
   load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/lists/%s.mat',mkpath));
disp('Lists loaded')

%calculations for mid

mk2=repmat(MktCap',size(RR,1),1);
mk2=mk2.*double(~isnan(RR));
mk2(mk2==0)=NaN;
[mid,trash,upsmid]=unique(midsector);%midsector is the standard classification
clear trash

for i=1:length(mid)
    Rss=RR(:,upsmid(:,1)==i);%group by sector
    mcw=mk2(:,upsmid(:,1)==i);%get market cap for companies
    mcwt=nansum(mcw,2);
    mcwt=repmat(mcwt,1,size(mcw,2));
    mcwf=mcw./mcwt;
    RS(:,i)=nansum(Rss.*mcwf,2);%calculate average
    clear Rss mcw*
end
clear i
disp('Sector computations done.')
else RS=RR;
end

%now pay attention to "windows" vector
windows=sort(windows);
if windows(1)==0%adjust month-to-date
   [n,tm]=month(upto);
   ty=num2str(year(upto));
   sd=sprintf('01-%s-%s',tm,ty);
   windows(1)=length(busdays(sd,upto,'daily'));
end
clear sd n tm ty

for i=1:length(windows)
[rho,pval]=corr(RS(end-windows(i):end,:));  
rhot=rho.*double(pval<=sig);
rhot=triu(rhot);
rhot(find(rhot==0))=NaN;
RHOS{i,1}=rhot;
clear rho* pval
disp(i)
end
clear i

clear BBGDATA RR datatype e emailys midsector mk2 s savepath seclistpath seclistvarname upsmid
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/C-%s-%s.mat',sectype,upto));
disp('Done!')
