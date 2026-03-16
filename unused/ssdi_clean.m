for y=1979:1979
tic
load('C:/Users/Lorenzo/Documents/MATLAB/Studies/ssdi/totals.mat');
p=sprintf('%s',num2str(y));
cd(p);

z=floor(w(find(w(:,1)==y),2)/20);
for x=1:z
fn=sprintf('C:/Users/Lorenzo/Documents/MATLAB/Studies/ssdi/%s/ssdi_%s_%s.mat',num2str(y),num2str(y),num2str(x));
load(fn);
%disp('file loaded');

%general clearance
s(1:min(strfind(s,'<br>Record?</tr>'))+length('<br>Record?</tr>'))=[];
s(strfind(s,'</table>'):end)=[];

%count records
starts=strfind(s,'<tr><td>');
ends=strfind(s,'</td></tr>');
t=length(starts);
sl=length('<tr><td>');
el=length('</tr></td>');


%loop on records
for i=1:t
     ss=s(starts(i)+sl:ends(i));
     name{i,x}=ss(1:min(strfind(ss,'</td><td>')-1));
     ss(1:min(strfind(ss,'</td><td>')+8))=[];
     birth{i,x}=ss(1:min(strfind(ss,'</td><td>')-1));
     ss(1:min(strfind(ss,'</td><td>')+8))=[];
     death{i,x}=ss(1:min(strfind(ss,'</td><td>')-1));
     ss(1:min(strfind(ss,'</td><td>')+8))=[];
     clear ss
end
clear i starts ends el sl t s fn 
end
birth=reshape(birth,size(birth,1)*size(birth,2),1);
death=reshape(death,size(death,1)*size(death,2),1);
name=reshape(name,size(name,1)*size(name,2),1);
clear z p
save cons
cd('..')
clear birth death name x y *year* j w t20 url
duration=toc
end


