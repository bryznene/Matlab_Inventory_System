% ── INVENTORY ────────────────────────────────────────────
function showInventory(content, paths, W)
% SHOWINVENTORY  Stock view page.

    uilabel(content,'Text','Inventory', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    tbl = uitable(content,'Position',[0 0 W 536]);
    tbl.ColumnName  = {'#','Product','Category','Available Stock','Status'};
    tbl.ColumnWidth = {40,370,220,260,210};
    tbl.RowName = {}; tbl.FontSize = 12;
    tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    tbl.ForegroundColor = [0.1 0.1 0.1];
    tbl.ColumnSortable = true;

    prods = loadProducts(paths);
    if isempty(prods), tbl.Data={}; return; end
    n=size(prods,1); td=cell(n,5);
    for i=1:n
        td{i,1}=i; td{i,2}=prods{i,2}; td{i,3}=prods{i,3}; td{i,4}=prods{i,6};
        if prods{i,6}<=prods{i,7}, td{i,5}='LOW STOCK'; else, td{i,5}='In Stock'; end
    end
    tbl.Data = td;
end
