function out=TrdStats(last,signalX)
ent=find(signalX(:,1)==1);
ext=find(signalX(:,1)==-1);

if length(ent)>length(ext), ext=[ext;length(last)];end
if length(ext)>length(ent), ent=[ent;length(last)];end


%if ent1 is the one with start lower than end then ent1 is long, otherwise
%ent in long (HAVE TO CHANGE MANNUALLY)
ent1=ent;
ext1=ext;

if ent(1,1)>ext(1,1), ext1(1,:)=[]; ext1=[ext1;length(last)];end
if ext(1,1)>ent(1,1), ent1(1,:)=[]; ent1=[ent1;length(last)];end
if ent1(end,1)==ext1(end,1),ext1(end,:)=[];ent1(end,:)=[];end



%longs
for i=1:length(ent1)
    dur=length(last(ent1(i):ext1(i)));
    maxret=(max(last(ent1(i):ext1(i)))/last(ent1(i)))-1;
    minret=(min(last(ent1(i):ext1(i)))/last(ent1(i)))-1;
    avgret=mean(price2ret(last(ent1(i):ext1(i))));
    stret=std(price2ret(last(ent1(i):ext1(i))));
    peakret=(max(last(ent1(i):ext1(i)))/min(last(ent1(i):ext1(i))))-1;
    thrret=(min(last(ent1(i):ext1(i)))/max(last(ent1(i):ext1(i))))-1;
    maxdd1=maxdrawdown(last(ent1(i):ext1(i)));
    %maxdd2=mean(minret,thrret);
    
    long(i,:)=[1 ent1(i) ext1(i) dur maxret minret avgret stret peakret thrret maxdd1];
     clear dur maxret minret avgret stret peakret thrret maxdd1 maxdd2
end
clear i

%shorts
for i=1:length(ext)
    dur=length(last(ext(i):ent(i)));
    maxret=(min(last(ext(i):ent(i)))/last(ext(i)))-1;
    minret=(max(last(ext(i):ent(i)))/last(ext(i)))-1;
    avgret=-1*mean(price2ret(last(ext(i):ent(i))));
    stret=std(price2ret(last(ext(i):ent(i))));
    peakret=(min(last(ext(i):ent(i)))/max(last(ext(i):ent(i))))-1;
    thrret=(max(last(ext(i):ent(i)))/min(last(ext(i):ent(i))))-1;
    maxdd1=-1*maxdrawdown(last(ext(i):ent(i)));
    %maxdd2=-1*mean(minret,thrret);
    
    short(i,:)=[-1 ext(i) ent(i) dur maxret minret avgret stret peakret thrret maxdd1];
     clear dur maxret minret avgret stret peakret thrret maxdd1 maxdd2
end
clear i

   

out=[long;short];