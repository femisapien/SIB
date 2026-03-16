function [b,s]=TDSeqRough(close,high,low)
% this is to be the DeMark TD Sequential Calculator. Starting from scratch



% first TD SETUP
%buy
tdsb0=double((close-lagmatrix(close,4))<0);
%sell
tdss0=double((close-lagmatrix(close,4))>0);

tdsb1=zeros(size(tdsb0,1),1);
tdss1=zeros(size(tdss0,1),1);

for i=2:size(tdsb0,1)
    if tdsb0(i)==1,tdsb1(i,1)=tdsb0(i)+tdsb1(i-1);else tdsb1(i,1)=0;end
    if tdss0(i)==1,tdss1(i,1)=tdss0(i)+tdss1(i-1);else tdss1(i,1)=0;end
end, clear i

tdsb2=double(tdsb1==9);
tdss2=double(tdss1==9);


%TD COUNTDOWN pre condition
tdcb0=double((close<=lagmatrix(low,2)));
tdcs0=double((close>=lagmatrix(high,2)));


%find all complete buy setups and set intervals from each one until the
%next one starts. This is the first, very basic, cancellation rule

%BUY
indb=find(tdsb1==9);
if length(indb)==1
    possible_b(:,1)=zeros(size(tdsb1,1),1);
    possible_b(indb:end,1)=1;
elseif  isempty(indb)~=1
for i=1:length(indb)-1
    possible_b(:,i)=zeros(size(tdsb1,1),1);
    possible_b(indb(i):indb(i+1)-8,i)=1;%the start of next completed cycle
end
possible_b(indb(i+1):end,i+1)=1;% the last one is different goes until the end of the series
clear i
else
possible_b(:,1)=zeros(size(tdsb1,1),1);
end

for i=1:size(possible_b,2)
possible_b2(:,i)=tdcb0.*possible_b(:,i);
end,clear i

possible_b2=cumsum(possible_b2);
possible_b3=zeros(size(possible_b2));

for i=1:size(possible_b2,2)
    if isempty(find(possible_b2(:,i)==13,1))~=1
        temp=find(possible_b2(:,i)==13,1);
        possible_b3(temp,i)=1;
    end
    clear temp
end, clear i



%SELL
inds=find(tdss1==9);
if length(inds)==1
    possible_s(:,1)=zeros(size(tdss1,1),1);
    possible_s(inds:end,1)=1;
elseif  isempty(inds)~=1
for i=1:length(inds)-1
    possible_s(:,i)=zeros(size(tdss1,1),1);
    possible_s(inds(i):inds(i+1)-8,i)=1;%the start of next completed cycle
end
possible_s(inds(i+1):end,i+1)=1;% the last one is different goes until the end of the series
clear i
else
     possible_s(:,1)=zeros(size(tdss1,1),1);
end

for i=1:size(possible_s,2)
possible_s2(:,i)=tdcs0.*possible_s(:,i);
end,clear i

possible_s2=cumsum(possible_s2);
possible_s3=zeros(size(possible_s2));

for i=1:size(possible_s2,2)
    if isempty(find(possible_s2(:,i)==13,1))~=1
        temp=find(possible_s2(:,i)==13,1);
        possible_s3(temp,i)=1;
    end
    clear temp
end, clear i


b=max(possible_b3,[],2);
s=max(possible_s3,[],2);



%possible_b3 is the first true candidate. The one in which only one buy
%setup was recorded

%cut the ones where the buy setup continues up to 12 (16?)

%cut the ones in which a sell setup occurred during countdown

%at day 13 (already identified) the low was less than the close at day 8


    