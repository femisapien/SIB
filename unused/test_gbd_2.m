mov_ws=733409;
mov_we=735385;
range=65;
for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    highs=temp(:,4);
    lows=temp(:,5);
    dates=temp(:,1);
    out{i,1}=FindHighLow_gbd(highs,lows,dates,range,mov_ws,mov_we);
    clear temp
    disp(i)
end
    