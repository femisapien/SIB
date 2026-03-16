function out=AvgTrueRange(true_range,w)
%Calculates Average True Range using the J. Welles Wilder averaging
%procedure over a window w

fp=sum(true_range(1:w,1))/w;
out=zeros(size(true_range,1),1);
out(w+1,1)=fp;

for i=w+2:size(true_range,1)
     out(i,1)=((w-1)*out(i-1,1)+true_range(i,1))/w;
end, clear i