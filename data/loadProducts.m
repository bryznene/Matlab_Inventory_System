function prods = loadProducts(paths)
% Load all products from products.csv
    prods = {}; if ~isfile(paths.prods), return; end
    fid = fopen(paths.prods,'r'); fgetl(fid); r = 0;
    while ~feof(fid)
        line = fgetl(fid); if ~ischar(line)||isempty(strtrim(line)), continue; end
        pts = strsplit(line,','); if numel(pts)<8, continue; end
        r=r+1; prods{r,1}=str2double(pts{1}); prods{r,2}=strtrim(pts{2});
        prods{r,3}=strtrim(pts{3}); prods{r,4}=strtrim(pts{4});
        prods{r,5}=str2double(pts{5}); prods{r,6}=str2double(pts{6});
        prods{r,7}=str2double(pts{7}); prods{r,8}=strtrim(pts{8});
    end
    fclose(fid);
end
end
