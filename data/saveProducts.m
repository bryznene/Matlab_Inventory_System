function saveProducts(paths, prods)
% Save all products to products.csv
    fid = fopen(paths.prods,'w');
    fprintf(fid,'ID,Name,Category,Description,Price,Stock,MinStock,DateAdded\n');
    for i = 1:size(prods,1)
        fprintf(fid,'%d,%s,%s,%s,%.2f,%d,%d,%s\n', ...
            prods{i,1}, prods{i,2}, prods{i,3}, prods{i,4}, ...
            prods{i,5}, prods{i,6}, prods{i,7}, prods{i,8});
    end
    fclose(fid);
end
end
