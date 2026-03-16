function out=EZUpdateCorr(seclist,fields,savename,s,e)
clear
load(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/lists/%s.mat',seclist))


s=datestr(s);
e=datestr(e);
tic
c=bloomberg;
if isconnection(c)==1, disp('Connected!'), else disp('Not Connected'), end
BBGDATA = fetch(c,seclistvarname, 'HISTORY', fields, s, e,'dis');
close(c)
clear c
save(sprintf('C:/Users/Lorenzo/Documents/MATLAB/database/corrs/%s-START%s-END%s.mat',savename,s,e))


