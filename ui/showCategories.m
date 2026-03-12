function showCategories(content, paths, W, isAdmin, fig)
% SHOWCATEGORIES  Categories CRUD page.

    sel = -1;

    uilabel(content,'Text','Product Categories', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    if isAdmin
        uibutton(content,'push','Text','Edit', ...
            'Position',[20 548 80 30],'BackgroundColor',[1 1 1],'FontColor',[0.2 0.2 0.2], ...
            'FontSize',12,'ButtonPushedFcn',@(~,~) doEdit());
        uibutton(content,'push','Text','Delete', ...
            'Position',[108 548 80 30],'BackgroundColor',[1 1 1],'FontColor',[0.75 0.15 0.15], ...
            'FontSize',12,'ButtonPushedFcn',@(~,~) doDelCat());
        uibutton(content,'push','Text','+ Add New', ...
            'Position',[W-170 548 150 30],'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1], ...
            'FontSize',12,'FontWeight','bold','ButtonPushedFcn',@(~,~) showCatForm('add',{}));
    end

    tbl = uitable(content,'Position',[0 0 W 536]);
    tbl.ColumnName  = {'ID','Name','Description','Status'};
    tbl.ColumnWidth = {60,200,750,90};
    tbl.RowName = {}; tbl.FontSize = 12;
    tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    tbl.ForegroundColor = [0.1 0.1 0.1];
    tbl.ColumnSortable = true;
    tbl.CellSelectionCallback = @(~,e) onSel(e);
    refreshCats();

    function onSel(e), if ~isempty(e.Indices), sel=e.Indices(1); end, end

    function refreshCats()
        cats = loadCategories(paths);
        if isempty(cats), tbl.Data={}; return; end
        n=size(cats,1); td=cell(n,4);
        for i=1:n, td{i,1}=cats{i,1}; td{i,2}=cats{i,2}; td{i,3}=cats{i,3}; td{i,4}=cats{i,4}; end
        tbl.Data = td;
    end

    function doEdit()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        cats=loadCategories(paths); if sel>size(cats,1), return; end
        showCatForm('edit', cats(sel,:));
    end

    function doDelCat()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        cats=loadCategories(paths); if sel>size(cats,1), return; end
        c=uiconfirm(fig,sprintf('Delete "%s"?',cats{sel,2}),'Confirm', ...
            'Options',{'Delete','Cancel'},'DefaultOption',2,'CancelOption',2,'Icon','warning');
        if strcmp(c,'Delete'), cats(sel,:)=[]; saveCategories(paths,cats); sel=-1; refreshCats(); end
    end

    function showCatForm(mode, rowData)
        ff = uifigure('Name','Category','Position',[430 260 420 300],'Color',[1 1 1],'Resize','off');
        if strcmp(mode,'add'), ttxt='Add Category'; else, ttxt='Edit Category'; end

        uilabel(ff,'Text',ttxt,'Position',[20 256 300 26],'FontSize',15,'FontWeight','bold','FontColor',[0.15 0.15 0.15]);
        uipanel(ff,'Position',[0 248 420 1],'BackgroundColor',[0.88 0.88 0.88],'BorderType','none');

        uilabel(ff,'Text','Name','Position',[20 214 380 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        fn = uieditfield(ff,'text','Position',[20 186 380 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        uilabel(ff,'Text','Description','Position',[20 154 380 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        fd = uieditfield(ff,'text','Position',[20 126 380 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        uilabel(ff,'Text','Status','Position',[20 94 380 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        fs = uidropdown(ff,'Items',{'Active','Inactive'},'Position',[20 66 380 28],'FontSize',12,'BackgroundColor',[1 1 1]);

        if strcmp(mode,'edit') && ~isempty(rowData)
            fn.Value=rowData{2}; fd.Value=rowData{3}; fs.Value=rowData{4};
        end

        uibutton(ff,'push','Text','Save','Position',[60 18 120 34], ...
            'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1],'FontSize',13,'FontWeight','bold','ButtonPushedFcn',@(~,~) doSaveCat());
        uibutton(ff,'push','Text','Cancel','Position',[210 18 120 34], ...
            'BackgroundColor',[0.93 0.93 0.93],'FontColor',[0.35 0.35 0.35],'FontSize',13,'ButtonPushedFcn',@(~,~) close(ff));

        function doSaveCat()
            nm = strtrim(fn.Value);
            if isempty(nm), uialert(ff,'Name required.','Error'); return; end
            cats = loadCategories(paths);
            if strcmp(mode,'add')
                if isempty(cats), nid=1; else, nid=max(cell2mat(cats(:,1)))+1; end
                cats(end+1,:) = {nid, nm, fd.Value, fs.Value};
            else
                cats{sel,2}=nm; cats{sel,3}=fd.Value; cats{sel,4}=fs.Value;
            end
            saveCategories(paths, cats); close(ff); refreshCats();
        end
    end
end
