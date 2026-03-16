function out=MultRetBlp(BBGDATA,pers)
%function out=MultRetBlp(BBGDATA,pers)
%Applies function MultipleReturns to a database in BBGDATA form
%pers is the same as in MultipleReturns

for i=1:size(BBGDATA,2)
    temp=BBGDATA{1,i};
    d=temp(:,1);
    prices=temp(:,2);
    clear temp
    out{1,i}=[d prices MultipleReturns(prices,pers)];
    clear d prices
    disp(i)
end
    clear i
    