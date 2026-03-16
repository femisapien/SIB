yd=(year(date+693960));
ud=unique(yd);

for i=(size(ud,1)/2):size(ud,1)
    subplot(6,8,i+1-(size(ud,1)/2)), scatter(last(find(yd==ud(i)),1),volume(find(yd==ud(i)),1),'.'),title(num2str(ud(i)))
    set(gca,'xtick',[],'ytick',[])
    xlabel(num2str(ann_returns(i)))
end
