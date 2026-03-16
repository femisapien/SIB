function out=DMAC(prices)
%DMAC = Double MA Cross


%parameters 
map1=5;
map2=20;
map3=60;

d1=3;
d2=10;


%calculate MA's
series05=ma(prices,map1);
series20=ma(prices,map2);
series60=ma(prices,map3);


%crosses
c0560=SCross(series05,series60);
c2060=SCross(series20,series60);

%directions
d05=Direction(series05);
d20=Direction(series20);
d60=Direction(series60);

%cross and direction
cd0560=double(c0560.*d60==-1).*double(d05==1);%cross when ma60 points down and ma05 points up
cd2060=double(c2060.*d60==-1).*double(d20==1);

z1=cd0560+cd2060;%join both crosses as stated above
z2=find(z1==1);%find trade points
z3=diff(z2);%calculate distance between points
z41=double(z3>=d1);%at least d1 days between crosses
z42=double(z3<=d2);%at  most d2 days between crosses
z4=z41.*z42;%between d1 and d2 days
z5=[z4;0];%adjustment
z6=z2.*z5;%get points which verify distance between crosses
z6(find(z6==0),:)=[];%keep only positive signal points
z7=zeros(size(z1));%create signal series
z7(z6,1)=1;%put signals in their places

out=z7;
