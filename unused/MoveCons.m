anos=1943:1949;
for i=1:length(anos)
    cd('C:\Users\Lorenzo\Documents\MATLAB\Studies\ssdi');
    origem=sprintf('C:/Users/Lorenzo/Documents/MATLAB/Studies/ssdi/%s/',num2str(anos(i)));
    cd(origem);
    a=what;
    if sum(ismember(a.mat,'cons.mat'))~=0
    destino=sprintf('C:/Users/Lorenzo/Documents/MATLAB/Studies/ssdi/CONSOLIDATED/cons%s.mat',num2str(anos(i)));
    origem2=sprintf('C:/Users/Lorenzo/Documents/MATLAB/Studies/ssdi/%s/cons.mat',num2str(anos(i)));
    copyfile(origem2,destino);
    end
    clear origem* destino a 
    disp(i)
end
clear i
    
