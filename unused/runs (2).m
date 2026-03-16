function [rp, rm]=runs(series)

ret=[0;(series(2:end,1)-series(1:end-1,1))./abs(series(1:end-1,1))];
rplus=double(ret>0);
rminus=double(ret<0);
rflat=double(ret==0);

for i=1:length(rplus)-1
     ri(1,1)=rplus(1,1);
     if rplus(i+1,1)==0
        ri(i+1,1)=0;
     else ri(i+1,1)=ri(i,1)+rplus(i+1,1);
     end
end
clear i

for i=1:length(ri)-1
     if ri(i+1,1)==0
          rp(i,1)=ri(i,1);
     else rp(i,1)=0;
     end
end
     clear i ri
     
rp=[rp;rplus(end,1)];

for i=1:length(rminus)-1
     ri(1,1)=rminus(1,1);
     if rminus(i+1,1)==0
        ri(i+1,1)=0;
     else ri(i+1,1)=ri(i,1)+rminus(i+1,1);
     end
end
clear i

for i=1:length(ri)-1
     if ri(i+1,1)==0
          rm(i,1)=ri(i,1);
     else rm(i,1)=0;
     end
end
     clear i ri
     
rm=[rm;rminus(end,1)];

% for i=1:length(rflat)-1
%      ri(1,1)=rflat(1,1);
%      if rflat(i+1,1)==0
%         ri(i+1,1)=0;
%      else ri(i+1,1)=ri(i,1)+rflat(i+1,1);
%      end
% end
% clear i
% 
% for i=1:length(ri)-1
%      if ri(i+1,1)==0
%           rf(i,1)=ri(i,1);
%      else rf(i,1)=0;
%      end
% end
%      clear i ri
%      
% rf=[rf;rflat(end,1)];