function out=EZUpdateV3(seclistpath,savepath,s,e)


load(seclistpath);
seclistvarname=StockNames;

s=datestr(s);
e=datestr(e);


for i=1:size(seclistvarname,1)
c=blp;    
BBGDATA = history(c,seclistvarname{i,1},{'PX_LAST';'PX_VOLUME';'PX_HIGH';'PX_LOW';'PX_OPEN'}, s, e,{'daily','actual','active_days_only', 'nil_value'});
disp(i)
close(c), clear c
end
clear i

  

save(sprintf('%s-START%s-END%s.mat',savepath,s,e))

out='Historical Data Update: done!';