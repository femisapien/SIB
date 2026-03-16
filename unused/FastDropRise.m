function [fsignal,prehit,fasthit,dist]=FastDropRise(series,pre,fp,fl,fint,typepre,typef)
%find sequential pattern, called Fast Drop or Fast rise.
%Series hit a pre limit and then go on the opposite direction and hit the "fast" bound
%inputs
%    series, nan's removed
%    pre, the limit to be hit in first place
%    fp, the "fast" parameter to be hit AFTER pre
%    fl, "fast" bound, the limit value series can achieve after pre
%    fint, the window where a "fast" condition can be observed
%    typepre, the condition to characterize the hits. 
%             1 for "equal"
%             2 for "not equal"
%             3 for "less than"
%             4 for "less than or equal to"
%             5 for "greater than" 
%             6 for "greater than or equal to"
%    typef, the condition to characterize the hits. 
%             1 for "equal"
%             2 for "not equal"
%             3 for "less than"
%             4 for "less than or equal to"
%             5 for "greater than" 
%             6 for "greater than or equal to"


series(isnan(series))=[];
T=length(series);
fint=T-fint;


%first condition is to never hit fl. fl condition is symmetric to pre condition, ie, if pre is series>=pre, then 
% fl is series<fl
if      typepre==1
     fls=series~=fl;
elseif  typepre==2
     fls=series==fl;
elseif typepre==3
     fls=series>=fl;
elseif typepre==4
     fls=series>fl;
elseif typepre==5
     fls=series<=fl;
elseif typepre==6
     fls=series<fl;
end
sfls=sum(fls);
if sfls~=0, fsignal=-3;prehit=0;fasthit=0;dist=0;%if there is bound violation then nothing else is calculated
else
     if      typepre==1
          pres=series==pre;
     elseif  typepre==2
          pres=series~=pre;
     elseif typepre==3
          pres=series<pre;
     elseif typepre==4
          pres=series<=pre;
     elseif typepre==5
          pres=series>pre;
     elseif typepre==6
          pres=series>=pre;
     end
     cut=find(pres==1,1,'first');
     if isempty(cut)==1
          fsignal=-2;prehit=0;fasthit=0;dist=0;
     else
         prehit=cut;
        
          if fint>=cut
               series(1:fint)=[];
               
          else series(1:cut)=[];
               
          end
          if      typef==1
               fasts=series==fp;
          elseif  typef==2
               fasts=series~=fp;
          elseif typef==3
               fasts=series<fp;
          elseif typef==4
               fasts=series<=fp;
          elseif typef==5
               fasts=series>fp;
          elseif typef==6
               fasts=series>=fp;
          end
        ff=find(fasts==1,1,'first');
        if isempty(ff)==1, fsignal=-1;fasthit=0;dist=0;else fsignal=1;fasthit=max(fint,cut)+ff;dist=fasthit-prehit;end
     end
     
end

     