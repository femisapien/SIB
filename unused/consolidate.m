h=1979:2007;
for i=1:length(h)
     ii=num2str(h(i));
     load(sprintf('cons%s.mat',ii));
     q=datenum(birth);
     a=tabulate(q);a(a(:,2)==0,:)=[];
     CONS{i,1}=a;
     clear a b* d* e* ii j n* q* s* t* u* w x y*
     disp(i)
end
clear i 
     