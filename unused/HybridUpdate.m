function out=HybridUpdate(ndate,sectype,sold,eold)
%read the feed
flag1=sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/hybrids/FF_%s.xls',ndate);
[n,t,a]=xlsread(flag1,'data');

%create cell
for i=1:size(n,1)
    newb{1,i}=[n(i,1)+693960 n(i,2:end)];
end
clear i n t a
disp('new data loaded')


%load historical
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,sold,eold))
disp('database loaded')
oldb=BBGDATA;
clear BBGDATA

%join
for i=1:size(oldb,2)
    temp1=newb{1,i};
    temp2=oldb{1,i};
    if temp1(1)<=temp2(end,1)
         BBGDATA{1,i}=temp2;
    else BBGDATA{1,i}=[temp2;temp1];
    end
    clear temp*
end
clear i newb oldb

movefile(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,sold,eold),'C:/Users/Lorenzo/Documents/MATLAB/database/old parts');
disp('old database archived')
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-START%s-END%s.mat',sectype,sold,ndate))
disp('new database saved')
disp('Update: Done')
out=1;
