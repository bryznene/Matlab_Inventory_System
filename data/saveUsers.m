function saveUsers(paths, users)
% Save all users to users.csv
    fid = fopen(paths.users,'w'); fprintf(fid,'Username,Password,Role\n');
    for i = 1:size(users,1)
        fprintf(fid,'%s,%s,%s\n', users{i,1}, users{i,2}, users{i,3});
    end
    fclose(fid);
end
end
