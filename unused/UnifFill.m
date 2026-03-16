function out=UnifFill(incomplete,complete,ind)
%function to equalize two datasets given an index. Ideal to equalize time
%series with different date points. It takes the incomplete series and fill
%with the missing date points taken from the complete series and, if there
%is another time series (or more than one) fills the missing points with
%the previous point. 
%*** Can be improved to include an option of filling the incomplete or
%trimming the complete.
%Can be innacurate if there is a large sequence of
%missing observations, specially at the first data points. It is
%recomended to avoid this by filling at least the first 10 observations before
%using this function.
%INPUTS
     %imcomplete series with a index vector (commonly dates) to be compared and
     %completed.
     %complete vector, with elements comparable to the index series in the
     %incomplete series
     %ind, the column number in the incomplete series. Normally ind=1;

ic=size(incomplete,2);%set number of columns of incomplete to know what has to be done
if ic>1%if there is another data series then fill the new line with zeros
for i=1:size(complete,1)
if isempty(find(complete(i,1)==incomplete(:,1)))==1%looks for all points of complete into incomplete
eqd(i,:)=[complete(i,1) zeros(1,ic-1)];%if value is not found then insert it along with remaining columns, with zeros
else eqd(i,:)=incomplete(find(complete(i,1)==incomplete(:,1)),:);%if it is found just re-write it since the matrix increased in size
end
end
clear i
%after filling all missing points proceed to fill the zeroes for remaining
%columns. substitute zeros for adjacent values. 
%****can be improved adding the %choice of how to fill (using anterior, posterior, average, etc).


%first the first line. if it is zero then take values from second line (there's no one above!)
if eqd(1,2)==0&&eqd(2,2)~=0, 
     temp=eqd(2,2:end);
     eqd(1,:)=[eqd(1,1) temp];
end
clear temp

%then the rest
for i=2:size(eqd,1)
     if eqd(i,2)==0
          temp=eqd(i-1,2:end);
          eqd(i,:)=[eqd(i,1) temp];
     end
     clear temp
end
clear i
out=eqd;
else out=eqd;
end

     