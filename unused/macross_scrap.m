%parameters 
d1=3;
d2=10;

%crosses
c0560=SCross(series05,series60);
c2060=SCross(series20,series60);

%directions
d05=Direction(series1);
d20=Direction(series2);
d60=Direction(series3);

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
z7=zeros(size(z));%create signal series
z7(z6,1)=1;%put signals in their places
