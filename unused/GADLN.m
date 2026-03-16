function [gadln, elist]=GADLN(ilist,ts)
%do ADLN index for lots of indexes
%inputs are 
     % ilist: the list containing gouped indexes
     % ts: the length of time series to calculate ADNL


% ilist='Russell3k';
% ts=360;

%get index list from excel directory, using standard naming code
[n,elist]=xlsread(sprintf('C:/Users/Lorenzo/Documents/MATLAB/excel/%sNames.xls',ilist));clear n

for i=1:size(elist,1)
     iname=elist{i,1};
     out=ADLN(iname,ts);
     gadln{i,1}=out(:,3);
     clear out iname
     per=(i/size(elist,1))*100;
     save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/temp-%s-ADNL-%s.mat',ilist,datestr(today)));
     disp(i)
end
clear i per
delete(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/temp-%s-ADNL-%s.mat',ilist,datestr(today)));
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/%s-ADNL-%s.mat',ilist,datestr(today)));
disp('Done!')

% 
% subplot(3,4,1),plot(gadln{1,1}),title(elist{1,1})
% subplot(3,4,2),plot(gadln{2,1}),title(elist{2,1})
% subplot(3,4,3),plot(gadln{3,1}),title(elist{3,1})
% subplot(3,4,4),plot(gadln{4,1}),title(elist{4,1})
% subplot(3,4,5),plot(gadln{5,1}),title(elist{5,1})
% subplot(3,4,6),plot(gadln{6,1}),title(elist{6,1})
% subplot(3,4,7),plot(gadln{7,1}),title(elist{7,1})
% subplot(3,4,8),plot(gadln{8,1}),title(elist{8,1})
% subplot(3,4,9),plot(gadln{9,1}),title(elist{9,1})
% subplot(3,4,10),plot(gadln{10,1}),title(elist{10,1})
% subplot(3,4,11),plot(gadln{11,1}),title(elist{11,1})
% subplot(3,4,12),plot(gadln{12,1}),title(elist{12,1})