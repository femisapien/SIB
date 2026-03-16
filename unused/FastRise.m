function out=FastRise(series,dl,rp,ul,ulflag)

% see FastDrop, switch up for down

series(isnan(series),:)=[];
T=length(series);
ulcond=0;



if isempty(find(series<=dl,1))==1
     out=-1;
else
     pdl=find(series<=dl,1);
     series2=series(pdl:end);
     
     if isempty(find(series>=rp,1))==1
          out=-1;
     else prp=find(series2>=rp,1);
     end
end

if ulflag==0,
          ulcond=sum(series<=ul);
     else ulcond=sum(series2<=ul);
end
if ulcond~=0, out=-1;else out=prp;end