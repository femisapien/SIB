function out=DelBlpCol(blpcell,colnumber)
%delete unnecessary columns. designed to be used with time series data
%downloaded from bloomberg.
%inputs are:
     %blpcell containing a set of time series, each one is one entry in the cell.
     %colnumber, with the column to be deleted in each time series.

for i=1:size(blpcell,2)
     temp=blpcell{:,i};
     temp(:,colnumber)=[];
     out{1,i}=temp;
     clear temp
end
clear i