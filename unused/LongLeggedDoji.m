function out=LongLeggedDoji(open,high,low,close,ltol,dtol)

%attetion for different tols, one for legs - ltol - and other for doji -
%dtol.

legpart=Legs(open,high,low,close,ltol);
dojipart=Doji(open,close,dtol);

if ltol>100, ltol=100;end
if dtol>100, dtol=100;end
ltol=ltol/100;
dtol=dtol/100;

out=legpart.*dojipart;

