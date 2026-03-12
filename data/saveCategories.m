function saveCategories(paths, cats)
% Save all categories to categories.csv
    fid = fopen(paths.cats,'w'); fprintf(fid,'ID,Name,Description,Status\n');
    for i = 1:size(cats,1)
        fprintf(fid,'%d,%s,%s,%s\n', cats{i,1}, cats{i,2}, cats{i,3}, cats{i,4});
    end
    fclose(fid);
end
end
