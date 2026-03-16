% c=Bloomberg;
% spx_data = fetch(c, 'SPX Index' ,{'Close','High','Low'}, dts_beg, dts_end);
% close(c);
% clear c;
% out=ADX(spx_data(:,2),spx_data(:,3),spx_data(:,4),w);
