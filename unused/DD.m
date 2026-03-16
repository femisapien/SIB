function out=DD(c,l,v,npc1,npc2,fc2)
%finds distribution days
%c=close prices
%l=low prices
%h=high prices
%v=volume
%npc1=number of days to evaulate condition 1 (volume(t) > volume(t-npc1)
%npc2=number of days to compute average for condition 2 (Return(t) < fc2*ma(Return(t-npc2), ... , Return(t-1))
%fc2=factor to scale average on the second condition (see above)


%remove nans
nnnn=isnan(c)+isnan(l)+isnan(v);
nnnn=find(nnnn>0);
if isempty(nnnn)~=1
c(nnnn)=[];
l(nnnn)=[];
%h(nnnn)=[];
%v(nnnn)=[];
end

%calculate volume "returns"
rv=Returns(v,npc1,2);

%find the ones > 0
c1=rv>0;c1=double(c1);

%calculate close returns
rc=Returns(c,1,2);

%calculate MA of returns
marc=ma(rc,npc2);

%subtract MA from t's return
rclessmarc=rc-marc;

%find negatives on the above
c2=rclessmarc<0;c2=double(c2);

%DD's are the ones meeting both conditions
out=c1.*c2;





