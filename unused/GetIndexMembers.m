function ms=GetIndexMembers(iname)
%download index members from bloomberg, given index ticker
%also gives each member's weight

if isempty(strfind(iname,' Index'))==1,iname=sprintf('%s Index',iname);end

cblp=bloomberg;
%if isconnection(cblp)==1,disp('Connected');else, disp('Not Connected');end
ms=fetch(cblp,iname,'GETDATA', {'INDX_MWEIGHT'});
if max(size(ms))==1
     w=0;
     clear ms
     ms=fetch(cblp,iname,'GETDATA', {'INDX_MEMBERS'});
else w=1;
end
     
close(cblp)

if w==0
ms=ms.INDX_MEMBERS{1,1};
ms=[ms num2cell(zeros(size(ms,1),1))];
else ms=ms.INDX_MWEIGHT{1,1} 
end