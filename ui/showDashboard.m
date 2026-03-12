function showDashboard(content, paths, W)
% SHOWDASHBOARD  Home page with summary cards and recent invoices.

    uilabel(content,'Text','Dashboard', ...
        'Position',[20 588 400 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 580 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    cats    = loadCategories(paths);
    prods   = loadProducts(paths);
    invData = loadInvoiceData(paths);

    lowStock = 0;
    for i = 1:size(prods,1)
        if prods{i,6} <= prods{i,7}, lowStock = lowStock+1; end
    end
    totalSales = 0;
    for i = 1:size(invData,1), totalSales = totalSales + invData{i,5}; end

    % ── Summary Cards ─────────────────────────────
    cards = {
        'Total Categories', num2str(size(cats,1)),    [0.22 0.48 0.9];
        'Total Products',   num2str(size(prods,1)),   [0.15 0.65 0.45];
        'Total Invoices',   num2str(size(invData,1)), [0.85 0.55 0.1];
        'Low Stock Items',  num2str(lowStock),        [0.8 0.22 0.25];
    };
    cx = 20;
    for k = 1:4
        cp = uipanel(content,'Position',[cx 454 255 100], ...
            'BackgroundColor',[1 1 1],'BorderType','line');
        cp.HighlightColor = [0.88 0.88 0.92];
        uipanel(cp,'Position',[0 0 5 100],'BackgroundColor',cards{k,3},'BorderType','none');
        uilabel(cp,'Text',cards{k,1},'Position',[14 62 220 22],'FontSize',12,'FontColor',[0.45 0.45 0.55]);
        uilabel(cp,'Text',cards{k,2},'Position',[14 14 220 40],'FontSize',28,'FontWeight','bold','FontColor',cards{k,3});
        cx = cx + 268;
    end

    % ── Recent Invoices Table ─────────────────────
    uilabel(content,'Text','Recent Invoices', ...
        'Position',[20 424 300 24],'FontSize',14,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);

    rt = uitable(content,'Position',[0 155 W 265]);
    rt.ColumnName  = {'Invoice ID','Date','Customer','Total Items','Total Amount (PHP)'};
    rt.ColumnWidth = {120,165,430,120,265};
    rt.RowName = {}; rt.FontSize = 12;
    rt.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    rt.ForegroundColor = [0.1 0.1 0.1];

    if ~isempty(invData)
        n = size(invData,1); td = cell(n,5);
        for i = 1:n
            td{i,1}=invData{i,1}; td{i,2}=invData{i,2};
            td{i,3}=invData{i,3}; td{i,4}=invData{i,4}; td{i,5}=invData{i,5};
        end
        rt.Data = td;
    end

    uilabel(content,'Text',sprintf('Total Sales: PHP %.2f', totalSales), ...
        'Position',[20 114 400 28],'FontSize',14,'FontWeight','bold','FontColor',[0.1 0.5 0.3]);
end
