function users = loadUsers(paths)
% Load all users from users.csv
    users = {}; fid = fopen(paths.users,'r'); fgetl(fid); r = 0;
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line)||isempty(strtrim(line)), continue; end
        pts = strsplit(line,','); if numel(pts)<3, continue; end
        r=r+1; users{r,1}=strtrim(pts{1}); users{r,2}=strtrim(pts{2}); users{r,3}=strtrim(pts{3});
    end
    fclose(fid);
end
end
