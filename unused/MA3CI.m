function out=MA3CI(series,ps,pm,pl,ts,te)

if ps>length(series),ps=length(series)-3;end
if pm>length(series),pm=length(series)-3;end
if pl>length(series),pl=length(series)-3;end
    

mas=ma(series,ps);
mas(find(mas==0),:)=mas(find(mas~=0,1),:);
mam=ma(series,pm);%eliminate zeros
mam(find(mam==0),:)=mam(find(mam~=0,1),:);
mal=ma(series,pl);
mal(find(mal==0),:)=mal(find(mal~=0,1),:);

masd=[0;sign(diff(mas))];
mamd=[0;sign(diff(mam))];
mald=[0;sign(diff(mal))];


% short and long MA must have opposite sides. Only s1=-1 matters
s1=masd.*mald;
s1(s1~=-1,:)=0;

%long and short MA crosses 
s2=SCross(mas,mal);

%opposite signs and cross
s3=s1.*s2;

% medium and long MA must have opposite sides. Only s4=-1 matters
s4=mamd.*mald;
s4(s4~=-1,:)=0;

%long and short MA crosses 
s5=SCross(mam,mal);

%opposite signs and cross
s6=s4.*s5;

%walk the first signal from ts to te
for i=1:te-ts+1,
    c{:,i}=[s3(i+ts+1:end,:);zeros(i+ts,1)];
end
s7=cell2mat(c);
clear i c

s8=repmat(s6,1,size(s7,2));

s9=sum(s7.*s8,2);
s9(s9>1,:)=0;

s10=[0;-1*sign(diff(mal))];

sf=s9.*s10;

out=sf;
% MA Cross Indicator
% 
% Intuition
% Long-term (60 days) has been negative, starts to pick up in last 5 days and then confirms with 20-day MA but without being overbought (60-day still points down in second cross).
% 
% Rules
% MA 60D points down at t ok
% MA 05D points up at t ok
% MA 05D crosses MA 60D at t ok
% MA 60D points down at t' (t+2<t'<=t+9)*
% MA 20D points up at t'
% MA 20D crosses MA 60D at t'

