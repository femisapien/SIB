function out=JWWAvg(series,w)
%computes the annoying J. Welles Wilder Average for technical indicators

first_point=nansum(series(1:w,1))/w;

final_series=zeros(size(series,1),1);

final_series(w+1,1)=first_point;

for i=w+2:size(series,1)
     final_series(i,1)=((w-1)*final_series(i-1,1)+series(i,1))/w;
     
end
clear i

out=final_series;