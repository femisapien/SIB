function out=FindHighLow_gbd(highs,lows,dates,range,mov_ws,mov_we)

mov_ws=dates(1,1);
mov_we=dates(end,1);

tot=size(dates,1);
w=floor(tot/range);
rem=tot-(w*range);
if rem~=0
range1=1;
r=rem:range:size(dates,1);
range1=[range1;r'];
else
    range1=1;
r=0:range:size(dates,1);
r=r';r=r(2:end,:);
range1=[range1;r];
end

% if size(dates,1)<range
%      range=size(dates,1);
% end
if rem~=0
ind=w+1; else ind=w;end
   
       
        for i=1:ind
highs2=highs(range1(i,1):range1(i+1,1));
lows2=lows(range1(i,1):range1(i+1,1));
dates2=dates(range1(i,1):range1(i+1,1));

Mdata=max(highs2);
Mloc=dates2(find(highs2(:,1)==Mdata,1,'last'));

mdata=min(lows2);
mloc=dates2(find(lows2(:,1)==mdata,1,'last'));

out{i,:}=[Mloc-693960 mloc-693960];
clear highs2 lows2 dates2 Mdata Mloc mdata mloc
end
clear w tot rem r range1 i
out=cell2mat(out);
% outlh=unique(out(:,1));
% outll=unique(out(:,2));

