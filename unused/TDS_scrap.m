clear, clc
load sptest
%buy series
Brinit=Returns(seriesc,2,1);
Srinit=-1*Brinit;%only this inversion is needed for the block

Brinit=Brinit>0;
Srinit=Srinit>0;

Brinit=[Brinit(2:end,:);zeros(1,1)];%adjustment to multiply by rsetup
Srinit=[Srinit(2:end,:);zeros(1,1)];%adjustment to multiply by rsetup

Brsetup=Returns(seriesc,4,1);
Srsetup=-1*Brsetup;%only this inversion is needed for the block

Brsetup=Brsetup<0;
Srsetup=Srsetup<0;


for i=1:size(Brinit,1)-9-1
Brcount(i,1)=Brinit(i,1).*sum(Brsetup(i+1:i+1+9));
end
clear i
Brcount=[zeros(9+1,1);Brcount];
Srcancel2=Brcount>0;Srcancel2=1-Srcancel2;%CANCELLATION RULE 2 HERE BEFORE KILLING THE VALID SETUP POINTS
xBrcount=Brcount>=9;
%rcount=msum(rsetup,9);

for i=1:size(Srinit,1)-9-1
Srcount(i,1)=Srinit(i,1).*sum(Srsetup(i+1:i+1+9));
end
clear i
Srcount=[zeros(9+1,1);Srcount];
Brcancel2=Srcount>0;Brcancel2=1-Brcancel2;%CANCELLATION RULE 2 HERE BEFORE KILLING THE VALID SETUP POINTS
xSrcount=Srcount>=9;

Brperfect11=Returns(seriesl,2,1);Brperfect11=Brperfect11<0;%pl(9)-pl(7)
Brperfect12=Returns(seriesl,1,1);Brperfect12=Brperfect12<0;%pl(9)-pl(6)
%replicate for 
%p(8)-p(7)
%p(8)-p(6)

Srperfect11=Returns(seriesh,2,1);Srperfect11=Srperfect11>0;%pl(9)-pl(7)
Srperfect12=Returns(seriesh,1,1);Srperfect12=Srperfect12>0;%pl(9)-pl(6)
%replicate for 
%p(8)-p(7)
%p(8)-p(6)

rseriesl2=seriesl;
rseriesh2=seriesh;

rseriesl2(end-1:end,:)=[];
rseriesl2=[zeros(2,1);rseriesl2];%correct removing two last and inserting two zeros. same as pushing forward two obs.

rseriesh2(end-1:end,:)=[];
rseriesh2=[zeros(2,1);rseriesh2];%correct removing two last and inserting two zeros. same as pushing forward two obs.


Brseriesc2=seriesc;
Srseriesc2=seriesc;


Brseriesc2(1:2,:)=0;%correct putting zeros at two first places to compute subtraction.
Srseriesc2(1:2,:)=0;%correct putting zeros at two first places to compute subtraction.


xBrcd=Brseriesc2-rseriesl2;xBrcd=xBrcd<0;
Srcd=Srseriesc2-rseriesh2;Srcd=Srcd>0;%ANOTHER IMPORTANT INVERSION HERE

rseriesl3=seriesl;rseriesl3(1:12,:)=0;%correct putting zeros at 12 first places to compute subtraction.
rseriesh3=seriesh;rseriesh3(1:12,:)=0;%correct putting zeros at 12 first places to compute subtraction.

Brseriesc3=seriesc;Brseriesc3(1:12,:)=[];Brseriesc3=[zeros(12,1);Brseriesc3];
Srseriesc3=seriesc;Srseriesc3(1:12,:)=[];Srseriesc3=[zeros(12,1);Srseriesc3];

Brcde=rseriesl3-Brseriesc3;Brcde=Brcde<=0;%ENHANCER
Srcde=rseriesh3-Srseriesc3;Srcde=Srcde>=0;

Brcmax=mmax(seriesh,9);%CANCEL RULE 1. 
Srcmin=mmin(seriesl,9);%CANCEL RULE 1. 


Brcancels1=seriesl-Brcmax;Brcancels1=Brcancels1>0;
Srcancels1=seriesh-Srcmin;Srcancels1=Srcancels1<0;

Brseriesc4=seriesc;Brseriesc4(1,:)=[];Brseriesc4=[zeros(1,1);Brseriesc4];
Srseriesc4=seriesc;Srseriesc4(1,:)=[];Srseriesc4=[zeros(1,1);Srseriesc4];

Brcancels2=Brseriesc4-Brcmax;Brcancels2=Brcancels2>0;
Srcancels2=Srseriesc4-Srcmin;Srcancels2=Srcancels2<0;

Brcancel1=Brcancels1.*Brcancels2;Brcancel1=1-Brcancel1;%invert to keep --> 1-cancel
Srcancel1=Srcancels1.*Srcancels2;Srcancel1=1-Srcancel1;

Bcancel=Brcancel1.*Brcancel2;Bcancel=Bcancel>0;
xBrcd2=xBrcd.*Bcancel;
Scancel=Srcancel1.*Srcancel2;Scancel=Scancel>0;
Srcd2=Srcd.*Scancel;

Brtrigger=find(xBrcount==1);
if length(Brtrigger)==0
     Brcdcount=zeros(size(xBrcd));
else
     for i=1:length(Brtrigger)
          t=Brtrigger(i);
          xBrcdcount(:,i)=[zeros(t-1,1);cumsum(xBrcd(t:end,1))];
          xBrcdcount2(:,i)=[zeros(t-1,1);cumsum(xBrcd2(t:end,1))];
          clear t
     end
end
clear i


Srtrigger=find(xSrcount==1);
if length(Srtrigger)==0
     Srcdcount=zeros(size(Srcd));
else
     for i=1:length(Srtrigger)
          t=Srtrigger(i);
          xSrcdcount(:,i)=[zeros(t-1,1);cumsum(Srcd(t:end,1))];
          xSrcdcount2(:,i)=[zeros(t-1,1);cumsum(Srcd2(t:end,1))];
          clear t
     end
end
clear i


for i=1:size(xBrcdcount2,2)
xB13(:,i)=find(xBrcdcount2(:,i)==13,1,'first');
end, clear i

for i=1:size(xSrcdcount2,2)
xS13(:,i)=find(xSrcdcount2(:,i)==13,1,'first');
end, clear i



clear r* s* S* B* 


