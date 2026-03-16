c=bloomberg;
data=fetch(c,'SPX Index', 'HISTORY', {'Last_Price';'High';'Low'}, '01/01/2000','02/28/2012');
close(c)
clear c
adx=calcadx(data(:,2),data(:,3),data(:,4),14);
