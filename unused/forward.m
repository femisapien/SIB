function out=forward(series,p)
%function out=forward(series,p)
%create a forward series (as opposite of lag)
%series is a vector
%p is the parameter to set how many periods ahead

out=[series(p+1:end,1);zeros(p,1)];