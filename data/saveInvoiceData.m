function saveInvoiceData(paths, invData)
% Save all invoices to invoices.csv
    fid = fopen(paths.inv,'w'); fprintf(fid,'InvoiceID,Date,Customer,TotalItems,TotalAmount\n');
    for i = 1:size(invData,1)
        fprintf(fid,'%s,%s,%s,%d,%.2f\n', ...
            invData{i,1}, invData{i,2}, invData{i,3}, invData{i,4}, invData{i,5});
    end
    fclose(fid);
end
end
