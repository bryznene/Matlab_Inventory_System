function invData = loadInvoiceData(paths)
% Load all invoices from invoices.csv
% Note: date field may contain spaces (e.g. "2026-03-09 14:30")
% so we always read TotalItems and TotalAmount from the last two tokens.
    invData = {}; if ~isfile(paths.inv), return; end
    fid = fopen(paths.inv,'r'); fgetl(fid); r = 0;
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line)||isempty(strtrim(line)), continue; end
        pts = strsplit(line,','); if numel(pts)<5, continue; end
        r=r+1;
        invData{r,1} = strtrim(pts{1});
        invData{r,2} = strtrim(pts{2});
        invData{r,3} = strtrim(strjoin(pts(3:end-2),','));
        invData{r,4} = str2double(strtrim(pts{end-1}));
        invData{r,5} = str2double(strtrim(pts{end}));
    end
    fclose(fid);
end
end
