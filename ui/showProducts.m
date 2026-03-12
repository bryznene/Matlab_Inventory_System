function showProducts(content, paths, W, isAdmin, fig)
% SHOWPRODUCTS  Products CRUD page.

    sel = -1;

    uilabel(content,'Text','Product List', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    if isAdmin
        uibutton(content,'push','Text','Edit', ...
            'Position',[20 548 80 30],'BackgroundColor',[1 1 1],'FontColor',[0.2 0.2 0.2], ...
            'FontSize',12,'ButtonPushedFcn',@(~,~) doEditProd());
        uibutton(content,'push','Text','Delete', ...
            'Position',[108 548 80 30],'BackgroundColor',[1 1 1],'FontColor',[0.75 0.15 0.15], ...
            'FontSize',12,'ButtonPushedFcn',@(~,~) doDelProd());
        uibutton(content,'push','Text','+ Add New', ...
            'Position',[W-170 548 150 30],'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1], ...
            'FontSize',12,'FontWeight','bold','ButtonPushedFcn',@(~,~) showProdForm('add',{}));
    end

    uilabel(content,'Text','Search:', ...
        'Position',[W-360 552 55 22],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
    sf = uieditfield(content,'text', ...
        'Position',[W-302 548 130 30],'FontSize',11, ...
        'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15], ...
        'ValueChangedFcn',@(~,~) doSearch());

    tbl = uitable(content,'Position',[0 0 W 536]);
    tbl.ColumnName  = {'ID','Name','Category','Description','Price','Stock','Min Stock','Status'};
    tbl.ColumnWidth = {55,160,130,330,90,65,75,65};
    tbl.RowName = {}; tbl.FontSize = 12;
    tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    tbl.ForegroundColor = [0.1 0.1 0.1];
    tbl.ColumnSortable = true;
    tbl.CellSelectionCallback = @(~,e) onSel(e);
    refreshProds();

    function onSel(e), if ~isempty(e.Indices), sel=e.Indices(1); end, end

    function doSearch()
        kw = strtrim(lower(sf.Value)); prods = loadProducts(paths);
        if isempty(kw), renderProds(prods); return; end
        r = {};
        for i=1:size(prods,1)
            if contains(lower(prods{i,2}),kw) || contains(lower(prods{i,3}),kw)
                r(end+1,:) = prods(i,:);
            end
        end
        renderProds(r);
    end

    function refreshProds(), renderProds(loadProducts(paths)); end

    function renderProds(prods)
        if isempty(prods), tbl.Data={}; return; end
        n=size(prods,1); td=cell(n,8);
        for i=1:n
            td{i,1}=prods{i,1}; td{i,2}=prods{i,2}; td{i,3}=prods{i,3};
            td{i,4}=prods{i,4}; td{i,5}=prods{i,5}; td{i,6}=prods{i,6}; td{i,7}=prods{i,7};
            if prods{i,6}<=prods{i,7}, td{i,8}='LOW'; else, td{i,8}='OK'; end
        end
        tbl.Data = td;
    end

    function doEditProd()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        prods=loadProducts(paths); if sel>size(prods,1), return; end
        showProdForm('edit', prods(sel,:));
    end

    function doDelProd()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        prods=loadProducts(paths); if sel>size(prods,1), return; end
        c=uiconfirm(fig,sprintf('Delete "%s"?',prods{sel,2}),'Confirm', ...
            'Options',{'Delete','Cancel'},'DefaultOption',2,'CancelOption',2,'Icon','warning');
        if strcmp(c,'Delete'), prods(sel,:)=[]; saveProducts(paths,prods); sel=-1; refreshProds(); end
    end

    function showProdForm(mode, rowData)
        ff = uifigure('Name','Product','Position',[370 140 460 500],'Color',[1 1 1],'Resize','off');
        if strcmp(mode,'add'), ttxt='Add Product'; else, ttxt='Edit Product'; end

        uilabel(ff,'Text',ttxt,'Position',[20 458 300 26],'FontSize',15,'FontWeight','bold','FontColor',[0.15 0.15 0.15]);
        uipanel(ff,'Position',[0 450 460 1],'BackgroundColor',[0.88 0.88 0.88],'BorderType','none');

        flds = {'Name','Category','Description','Price (PHP)','Stock','Min Stock'};
        ys   = [416 366 316 266 216 166];
        for k=1:6
            uilabel(ff,'Text',flds{k},'Position',[20 ys(k)+28 420 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
        end

        f_nm   = uieditfield(ff,'text','Position',[20 ys(1) 420 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        cats   = loadCategories(paths);
        cNames = {'(None)'};
        for k=1:size(cats,1), cNames{end+1}=cats{k,2}; end
        f_cat  = uidropdown(ff,'Items',cNames,'Position',[20 ys(2) 420 28],'FontSize',12,'BackgroundColor',[1 1 1]);
        f_desc = uieditfield(ff,'text','Position',[20 ys(3) 420 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);
        f_pr   = uieditfield(ff,'numeric','Position',[20 ys(4) 420 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15],'Limits',[0 Inf],'ValueDisplayFormat','%.2f');
        f_st   = uieditfield(ff,'numeric','Position',[20 ys(5) 420 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15],'Limits',[0 Inf],'ValueDisplayFormat','%d');
        f_ms   = uieditfield(ff,'numeric','Position',[20 ys(6) 420 28],'FontSize',12,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15],'Limits',[0 Inf],'Value',5,'ValueDisplayFormat','%d');

        if strcmp(mode,'edit') && ~isempty(rowData)
            f_nm.Value=rowData{2}; f_cat.Value=rowData{3}; f_desc.Value=rowData{4};
            f_pr.Value=rowData{5}; f_st.Value=rowData{6}; f_ms.Value=rowData{7};
        end

        uibutton(ff,'push','Text','Save','Position',[60 16 140 34], ...
            'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1],'FontSize',13,'FontWeight','bold','ButtonPushedFcn',@(~,~) doSaveProd());
        uibutton(ff,'push','Text','Cancel','Position',[230 16 140 34], ...
            'BackgroundColor',[0.93 0.93 0.93],'FontColor',[0.35 0.35 0.35],'FontSize',13,'ButtonPushedFcn',@(~,~) close(ff));

        function doSaveProd()
            nm = strtrim(f_nm.Value);
            if isempty(nm), uialert(ff,'Name required.','Error'); return; end
            prods = loadProducts(paths);
            if strcmp(mode,'add')
                if isempty(prods), nid=1001; else, nid=max(cell2mat(prods(:,1)))+1; end
                prods(end+1,:) = {nid,nm,f_cat.Value,f_desc.Value,f_pr.Value,f_st.Value,f_ms.Value,datestr(now,'yyyy-mm-dd')};
            else
                prods{sel,2}=nm; prods{sel,3}=f_cat.Value; prods{sel,4}=f_desc.Value;
                prods{sel,5}=f_pr.Value; prods{sel,6}=f_st.Value; prods{sel,7}=f_ms.Value;
            end
            saveProducts(paths, prods); close(ff); refreshProds();
        end
    end
end
