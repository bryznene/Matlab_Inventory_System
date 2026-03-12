function initFiles(paths)
% INITFILES  Create CSV data files if they don't exist yet.

    if ~isfile(paths.users)
        fid = fopen(paths.users,'w');
        fprintf(fid,'Username,Password,Role\n');
        fprintf(fid,'admin,admin123,admin\n');
        fprintf(fid,'user1,pass1,user\n');
        fclose(fid);
    end

    if ~isfile(paths.cats)
        fid = fopen(paths.cats,'w');
        fprintf(fid,'ID,Name,Description,Status\n');
        fclose(fid);
    end

    if ~isfile(paths.prods)
        fid = fopen(paths.prods,'w');
        fprintf(fid,'ID,Name,Category,Description,Price,Stock,MinStock,DateAdded\n');
        fclose(fid);
    end

    if ~isfile(paths.sales)
        fid = fopen(paths.sales,'w');
        fprintf(fid,'InvoiceID,Customer,ProductID,ProductName,Qty,Price,Total,Date\n');
        fclose(fid);
    end

    if ~isfile(paths.inv)
        fid = fopen(paths.inv,'w');
        fprintf(fid,'InvoiceID,Date,Customer,TotalItems,TotalAmount\n');
        fclose(fid);
    end
end
