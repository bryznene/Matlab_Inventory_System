% ── INVOICES ─────────────────────────────────────────────
function showInvoices(content, paths, W, isAdmin, fig)
% SHOWINVOICES  Invoices listing page.

    sel = -1;

    uilabel(content,'Text','Invoices', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    if isAdmin
        uibutton(content,'push','Text','Delete', ...
            'Position',[20 548 80 30],'BackgroundColor',[1 1 1],'FontColor',[0.75 0.15 0.15], ...
            'FontSize',12,'ButtonPushedFcn',@(~,~) doDelInv());
    end

    tbl = uitable(content,'Position',[0 0 W 536]);
    tbl.ColumnName  = {'Invoice ID','Date','Customer','Total Items','Total Amount (PHP)'};
    tbl.ColumnWidth = {120,165,440,120,255};
    tbl.RowName = {}; tbl.FontSize = 12;
    tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    tbl.ForegroundColor = [0.1 0.1 0.1];
    tbl.ColumnSortable = true;
    tbl.CellSelectionCallback = @(~,e) onSel(e);
    refreshInv();

    function onSel(e), if ~isempty(e.Indices), sel=e.Indices(1); end, end

    function refreshInv()
        invData = loadInvoiceData(paths);
        if isempty(invData), tbl.Data={}; return; end
        n=size(invData,1); td=cell(n,5);
        for i=1:n
            td{i,1}=invData{i,1}; td{i,2}=invData{i,2}; td{i,3}=invData{i,3};
            td{i,4}=invData{i,4}; td{i,5}=invData{i,5};
        end
        tbl.Data = td;
    end

    function doDelInv()
        if sel<1, uialert(fig,'Select a row first.','Info'); return; end
        invData=loadInvoiceData(paths); if sel>size(invData,1), return; end
        c=uiconfirm(fig,sprintf('Delete invoice "%s"?',invData{sel,1}),'Confirm', ...
            'Options',{'Delete','Cancel'},'DefaultOption',2,'CancelOption',2,'Icon','warning');
        if strcmp(c,'Delete'), invData(sel,:)=[]; saveInvoiceData(paths,invData); sel=-1; refreshInv(); end
    end
end
