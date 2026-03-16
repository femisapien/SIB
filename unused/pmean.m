function out=pmean(series,p)
%computes power mean of a given series, excludes nan's

series=series(~isnan(series));

   if size(series,1) > size(series,2)
        dim=1;
   elseif size(series,1) < size(series,2)
        dim=2;
   else
        error('Cannot compute mean for a scalar.')
   end

  n=size(series,dim);
  
  for i=1:min(size(series))
  if dim==1
       series2=series(:,i);
  else series2=series(i,:);
  end
  series2=series2.^p;
  s=sum(series2,dim);
  if dim==1 
  out(i,:)=(1/n)*s^(1/p);
  else out(:,1)=(1/n)*s^(1/p);
  end
  clear series2 s
  end
