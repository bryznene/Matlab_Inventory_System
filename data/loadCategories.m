function cats = loadCategories(paths)
% Load all categories from categories.csv
    cats = {}; if ~isfile(paths.cats), return; end
    fid = fopen(paths.cats,'r'); fgetl(fid); r = 0;
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line)||isempty(strtrim(line)), continue; end
        pts = strsplit(line,','); if numel(pts)<4, continue; end
        r=r+1; cats{r,1}=str2double(pts{1}); cats{r,2}=strtrim(pts{2});
        cats{r,3}=strtrim(strjoin(pts(3:end-1),',')); cats{r,4}=strtrim(pts{end});
    end
    fclose(fid);
end
end
