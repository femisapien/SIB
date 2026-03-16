% % 1. Access the current project
% p = currentProject;
% allFiles = {p.Files.Path};
% dependencyData = {};
% 
% fprintf('Mapping dependencies for %d files. This may take a minute...\n', numel(allFiles));
% 
% % 2. Loop through every file to find its specific requirements
% for i = 1:numel(allFiles)
%     [fList, ~] = matlab.codetools.requiredFilesAndProducts(allFiles{i});
%     
%     for j = 1:numel(fList)
%         % Filter: Keep only custom files and ignore the file itself
%         if ~startsWith(fList{j}, matlabroot) && ~strcmp(fList{j}, allFiles{i})
%             dependencyData = [dependencyData; {allFiles{i}, fList{j}}];
%         end
%     end
% end
% 
% % 3. Convert to a table and export to Excel
% if isempty(dependencyData)
%     fprintf('No custom dependencies found. All files may be standalone.\n');
% else
%     T = cell2table(dependencyData, 'VariableNames', {'File_To_Convert', 'Required_Custom_Dependency'});
%     writetable(T, 'Full_Migration_Roadmap.xlsx');
%     fprintf('Success. "Full_Migration_Roadmap.xlsx" created.\n');
% end

% 1. Define only the main scripts you actually run
entryPoints = ["xRunSibillaTasks202510.m"; "xModel1.m"]; 

% 2. Trace all unique dependencies for ONLY these files
activeFiles = string.empty(0,1); % Initialize as an empty column vector

for i = 1:numel(entryPoints)
    try
        [list, ~] = matlab.codetools.requiredFilesAndProducts(entryPoints(i));
        % list(:) forces the result into a column vector to fix the vertcat error
        activeFiles = [activeFiles; string(list(:))]; 
    catch
        fprintf('Warning: Could not analyze %s. Check if it is in your path.\n', entryPoints(i));
    end
end
activeFiles = unique(activeFiles);

% Filter: Keep only custom code, remove MATLAB built-in toolbox files
activeFiles = activeFiles(~startsWith(activeFiles, matlabroot));
numActive = numel(activeFiles);

% 3. Calculate Tiers (0 = Bottom utilities, Higher = Main Runners)
fileData = table(activeFiles, 'VariableNames', {'Path'});
fileData.Tier = zeros(numActive, 1);
fileData.Dependencies = cell(numActive, 1);

for i = 1:numActive
    [dList, ~] = matlab.codetools.requiredFilesAndProducts(activeFiles(i));
    dList = string(dList(:));
    % Only track dependencies that are within your 'active' subset
    activeDeps = dList(ismember(dList, activeFiles) & ~strcmp(dList, activeFiles(i)));
    fileData.Dependencies{i} = activeDeps;
end

% Assign Tiers (0 = Independent, 1 = Depends on 0, etc.)
for iter = 1:10 
    for i = 1:numActive
        deps = fileData.Dependencies{i};
        if ~isempty(deps)
            depIndices = ismember(fileData.Path, deps);
            if any(depIndices)
                fileData.Tier(i) = max(fileData.Tier(depIndices)) + 1;
            end
        end
    end
end

% 4. Export the Roadmap to Excel
fileData = sortrows(fileData, 'Tier');
[~, names, exts] = cellfun(@fileparts, cellstr(fileData.Path), 'UniformOutput', false);
fileData.FileName = strcat(string(names), string(exts));
finalTable = fileData(:, {'Tier', 'FileName', 'Path'});

writetable(finalTable, 'Targeted_Python_Migration_Roadmap.xlsx');
fprintf('Success! %d active files mapped into tiers.\n', numActive);