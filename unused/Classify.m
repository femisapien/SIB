function [nM,vM,auxM,nm,vm,auxm]=Classify(series,names,aux,n)
%extracts n first and n last values from a series, and labels then according to series name
%totally tailred function, only works with a specific dataset
%just an applicaiton of sortrows

if size(series,1)<n
     namesM=0;
     namesm=0;
     valuesM=0;
     valuesm=0;
     auxM=0;
     auxm=0;
end

[vM,pM]=sortrows(series,1);
[vm,pm]=sortrows(series,-1);

vM=vM(1:n);
pM=pM(1:n);
nM=names(pM);
auxM=aux(pM);
vm=vm(1:n);
pm=pm(1:n);
nm=names(pm);
auxM=aux(pM);