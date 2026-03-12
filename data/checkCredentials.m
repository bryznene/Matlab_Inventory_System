function [ok, role] = checkCredentials(paths, u, p)
% Check username and password against users.csv
    ok = false; role = 'user';
    fid = fopen(paths.users,'r'); fgetl(fid);
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line), continue; end
        pts = strsplit(line,','); if numel(pts)<3, continue; end
        if strcmp(strtrim(pts{1}),u) && strcmp(strtrim(pts{2}),p)
            ok = true; role = strtrim(pts{3}); break;
        end
    end
    fclose(fid);
end
end
