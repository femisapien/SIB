function out=VerifyHot(rsi_series,condtype,hp,oldd,newd,rcondtype,rp)
% function out=VerifyHot(rsi_series,condtype,hp,oldd,newd,rest)
% verify if rsi attains a certain condition (condtype)  in a time interval (newd)
% that has not been attained before (oldd) given a parameter (hp) and a
% restriction (rcondtype and rp). 


ls=length(rsi_series);


if ls<=newd%test if condition is verified
    if condtype==1
        c1=double(rsi_series==hp);
    elseif condtype==2
        c1=double(rsi_series<=hp);
    elseif condtype==3
        c1=double(rsi_series<hp);
    elseif condtype==4
        c1=double(rsi_series>=hp);
    elseif condtype==5
        c1=double(rsi_series>hp);
    elseif condtype==6
        c1=double(rsi_series~=hp);
    else c1=0;
    end
    
    if rcondtype==1%test if restriction is verified
        c2=double(rsi_series==rp);
    elseif rcondtype==2
        c2=double(rsi_series<=rp);
    elseif rcondtype==3
        c2=double(rsi_series<rp);
    elseif rcondtype==4
        c2=double(rsi_series>=rp);
    elseif rcondtype==5
        c2=double(rsi_series>rp);
    elseif rcondtype==6
        c2=double(rsi_series~=rp);
    else c2=0;
    end
    
    
elseif ls>newd&&ls<=oldd
    olds=rsi_series;
    news=rsi_series(end-newd+1:end,1);
    news2=rsi_series(1:end-newd,1);
    
    if condtype==1%test if condition is verified at the end
        c1=double(news==hp);
    elseif condtype==2
        c1=double(news<=hp);
    elseif condtype==3
        c1=double(news<hp);
    elseif condtype==4
        c1=double(news>=hp);
    elseif condtype==5
        c1=double(news>hp);
    elseif condtype==6
        c1=double(news~=hp);
    else c1=0;
    end
    
    if condtype==1%test if condition was verified before (kind of restriction)
        c11=double(news2==hp);
    elseif condtype==2
        c11=double(news2<=hp);
    elseif condtype==3
        c11=double(news2<hp);
    elseif condtype==4
        c11=double(news2>=hp);
    elseif condtype==5
        c11=double(news2>hp);
    elseif condtype==6
        c11=double(news2~=hp);
    else c11=0;
    end
    
    if rcondtype==1%test if restriction is verified in the whole series
        c2=double(olds==rp);
    elseif rcondtype==2
        c2=double(olds<=rp);
    elseif rcondtype==3
        c2=double(olds<rp);
    elseif rcondtype==4
        c2=double(olds>=rp);
    elseif rcondtype==5
        c2=double(olds>rp);
    elseif rcondtype==6
        c2=double(olds~=rp);
    else c2=0;
    end
    
    
else
    olds=rsi_series(end-oldd+1:end,1);
    news=rsi_series(end-newd+1:end,1);
    news2=olds(1:end-newd,1);
    
    if condtype==1%test if condition is verified at the end
        c1=double(news==hp);
    elseif condtype==2
        c1=double(news<=hp);
    elseif condtype==3
        c1=double(news<hp);
    elseif condtype==4
        c1=double(news>=hp);
    elseif condtype==5
        c1=double(news>hp);
    elseif condtype==6
        c1=double(news~=hp);
    else c1=0;
    end
    
    if condtype==1%test if condition was verified before (kind of restriction)
        c11=double(news2==hp);
    elseif condtype==2
        c11=double(news2<=hp);
    elseif condtype==3
        c11=double(news2<hp);
    elseif condtype==4
        c11=double(news2>=hp);
    elseif condtype==5
        c11=double(news2>hp);
    elseif condtype==6
        c11=double(news2~=hp);
    else c11=0;
    end
    
    
    
    
    if rcondtype==1%test if restriction is verified in the whole series
        c2=double(olds==rp);
    elseif rcondtype==2
        c2=double(olds<=rp);
    elseif rcondtype==3
        c2=double(olds<rp);
    elseif rcondtype==4
        c2=double(olds>=rp);
    elseif rcondtype==5
        c2=double(olds>rp);
    elseif rcondtype==6
        c2=double(olds~=rp);
    else c2=0;
    end
    
end

c1=max(c1);
c11=max(c11);
c11=1-c11;
c2=max(c2);
c2=1-c2;
out=c1*c2*c11;

    
    
    
    
    
    
    
    
    