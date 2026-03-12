% ── USERS ────────────────────────────────────────────────
function showUsers(content, paths, W, username, fig)
% SHOWUSERS  User management page (admin only).

    sel = -1;

    uilabel(content,'Text','Manage Users', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    uibutton(content,'push','Text','Add User', ...
        'Position',[20 548 110 30],'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1], ...
        'FontSize',12,'ButtonPushedFcn',@(~,~) showAddUser());
    uibutton(content,'push','Text','Delete User', ...
        'Position',[140 548 110 30],'BackgroundColor',[1 1 1],'FontColor',[0.75 0.15 0.15], ...
        'FontSize',12,'ButtonPushedFcn',@(~,~) doDelUser());

    tbl = uitable(content,'Position',[0 0 W 536]);
    tbl.ColumnName  = {'Username','Role'};
    tbl.ColumnWidth = {800,300};
    tbl.RowName = {}; tbl.FontSize = 13;
    tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    tbl.ForegroundColor = [0.1 0.1 0.1];
    tbl.CellSelectionCallback = @(~,e) onSel(e);
    refreshUsers();

    function onSel(e), if ~isempty(e.Indices), sel=e.Indices(1); end, end

    function refreshUsers()
        users = loadUsers(paths); if isempty(users), tbl.Data={}; return; end
        n=size(users,1); td=cell(n,2);
        for i=1:n, td{i,1}=users{i,1}; td{i,2}=users{i,3}; end
        tbl.Data = td;
    end

    function doDelUser()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        users=loadUsers(paths); if sel>size(users,1), return; end
        if strcmp(users{sel,1},username), uialert(fig,'Cannot delete your own account.','Error'); return; end
        c=uiconfirm(fig,sprintf('Delete user "%s"?',users{sel,1}),'Confirm', ...
            'Options',{'Delete','Cancel'},'DefaultOption',2,'CancelOption',2,'Icon','warning');
        if strcmp(c,'Delete'), users(sel,:)=[]; saveUsers(paths,users); sel=-1; refreshUsers(); end
    end

    function showAddUser()
        uf = uifigure('Name','Add User','Position',[450 280 380 340],'Color',[1 1 1],'Resize','off');
        uilabel(uf,'Text','Add New User','Position',[20 298 300 26],'FontSize',15,'FontWeight','bold','FontColor',[0.15 0.15 0.15]);
        uipanel(uf,'Position',[0 290 380 1],'BackgroundColor',[0.88 0.88 0.88],'BorderType','none');

        uilabel(uf,'Text','Username','Position',[20 258 330 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        u_n = uieditfield(uf,'text','Position',[20 228 340 30],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        uilabel(uf,'Text','Password','Position',[20 188 330 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        u_p = uieditfield(uf,'text','Position',[20 158 340 30],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        uilabel(uf,'Text','Role','Position',[20 118 330 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        u_r = uidropdown(uf,'Items',{'user','admin'},'Position',[20 88 340 30],'FontSize',13,'BackgroundColor',[1 1 1]);
        u_err = uilabel(uf,'Text','','Position',[20 58 340 20],'FontSize',11,'FontColor',[0.8 0.2 0.2],'HorizontalAlignment','center');

        uibutton(uf,'push','Text','Save','Position',[40 16 120 32], ...
            'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1],'FontSize',13,'FontWeight','bold','ButtonPushedFcn',@(~,~) saveUser());
        uibutton(uf,'push','Text','Cancel','Position',[200 16 120 32], ...
            'BackgroundColor',[0.93 0.93 0.93],'FontColor',[0.35 0.35 0.35],'FontSize',13,'ButtonPushedFcn',@(~,~) close(uf));

        function saveUser()
            un=strtrim(u_n.Value); up=strtrim(u_p.Value);
            if isempty(un)||isempty(up), u_err.Text='All fields required.'; return; end
            if userExists(paths,un), u_err.Text='Username taken.'; return; end
            fid=fopen(paths.users,'a'); fprintf(fid,'%s,%s,%s\n',un,up,u_r.Value); fclose(fid);
            close(uf); refreshUsers();
        end
    end
end
