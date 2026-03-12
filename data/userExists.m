function ok = userExists(paths, u)
% Check if a username already exists
    ok = false;
    fid = fopen(paths.users,'r'); fgetl(fid);
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line), continue; end
        pts = strsplit(line,','); if numel(pts)<1, continue; end
        if strcmp(strtrim(pts{1}),u), ok = true; break; end
    end
    fclose(fid);
end
end
