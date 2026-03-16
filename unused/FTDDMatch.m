function out=FTDDMatch(low,ftseries,ddseries,ftcount,ddcount,tspan)

ddseries=-1*ddseries;
ddcount=-1*ddcount;
ftcutstart=[1;find(ftseries==1)];
ftcutend=[find(ftseries==1)-1;size(ftseries,1)];

ftcut=[ftcutstart ftcutend];

for i=1:size(ftcut,1)
    temp=ddseries(ftcut(i,1):ftcut(i,2),1);
%     if size(temp,1)>tspan
%         temp=temp(end-tspan+1:end,1);
%     end
    ddsum{i,1}=max(cumsum(temp),ddcount);
    clear temp
end
clear i
ddsum=cell2mat(ddsum);

for i=2:size(ddsum,1),
    if ddsum(i-1,1)==ddcount,
       ddsum2(i,1)=0;
    else ddsum2(i,1)=ddsum(i,1);
    end;
end; 
clear i

ddsig=-1*double(ddsum2==ddcount);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ddcutstart=[1;find(ddsig==-1)];
ddcutend=[find(ddsig==-1)-1;size(ddsig,1)];

ddcut=[ddcutstart ddcutend];

for i=1:size(ddcut,1)
    temp=ftseries(ddcut(i,1):ddcut(i,2),1);
    ftsum{i,1}=cumsum(temp);
    clear temp
end
clear i
ftsum=cell2mat(ftsum);

for i=2:size(ftsum,1),
    if ftsum(i-1,1)==ftcount,
       ftsum2(i,1)=0;
    else ftsum2(i,1)=ftsum(i,1);
    end;
end; 
clear i

ftsig=double(ftsum2==ftcount);

out=[ftsig+ddsig ftsig ddsig];

a_s=find(out(:,1)==1);
b_e=find(out(:,1)==-1);

if a_s(1,1)>b_e(1,1)
    b_e=b_e(2:end,:);
end

if size(b_e,1)<size(a_s,1)
    b_e=[b_e;size(out,1)];
end

if size(a_s,1)~=size(b_e,1)
    error('FT and DD series have different lengths. Check.')
end


for i=1:size(a_s,1)
    lows=low(a_s(i):b_e(i),1);
    minlow(i,1)=min(lows);
    clear lows
end
clear i

mls=zeros(size(out,1),1);
for i=1:size(b_e,1)
    mls(b_e(i),1)=minlow(i,1);
end

clear i minlow

out=[out mls];

%disp('FT+DD Match: Done!')
