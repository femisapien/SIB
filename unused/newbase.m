s=datestr(now);
tic
c=bloomberg;
x1 = fetch(c,StockNames(1:1000,:), 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-Jan-1998', '08-Apr-2008','dis');
close(c)
clear c
save newbase2

c=bloomberg;
x2 = fetch(c,StockNames(1001:2000,:), 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-Jan-1998', '08-Apr-2008','dis');
close(c)
clear c
save newbase2


c=bloomberg;
x3 = fetch(c,StockNames(2001:3000,:), 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-Jan-1998', '08-Apr-2008','dis');
close(c)
clear c
save newbase2

c=bloomberg;
x4 = fetch(c,StockNames(3001:4000,:), 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-Jan-1998', '08-Apr-2008','dis');
close(c)
clear c
save newbase2

c=bloomberg;
x5 = fetch(c,StockNames(4001:5000,:), 'HISTORY', {'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW'}, '01-Jan-1998', '08-Apr-2008','dis');
close(c)
clear c

save newbase2
BBGDATA=[x1 x2 x3 x4 x5];
clear x*
save newbase2

duration=toc;

tit='New database 2 creation done!';
duration=duration/60;
e=datestr(now);
msg=sprintf('Download started at %s and finished at %s, taking %s minutes to complete. Have a good day!',s,e,num2str(duration));
att=[];
SEG('erica@sibillacapital.com',tit,msg,att);
exit