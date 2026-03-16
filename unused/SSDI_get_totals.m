function out=SSDI_get_totals(syear,eyear)

yearseq=syear:1:eyear;
for i=1:length(yearseq)
url=sprintf('http://ssdi.rootsweb.ancestry.com/cgi-bin/ssdi.cgi?&birth=%s&stat=a&start=1',num2str(yearseq(i)));
skey=sprintf('<tr><td>Birth Year</td><td>%s</td><td>',num2str(yearseq(i)));
ekey='</td><td>';
s=urlread(url);
s(1:strfind(s,skey)+39)=[];
s(strfind(s,ekey):end)=[];
out(i,1)=str2num(s);
clear s url skey
disp(i)
end
clear i


