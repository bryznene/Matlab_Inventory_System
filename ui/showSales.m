% ── SALES ────────────────────────────────────────────────
function showSales(content, paths, W, fig)
% SHOWSALES  Sales transaction page.

    uilabel(content,'Text','Sales Transaction', ...
        'Position',[20 588 800 28],'FontSize',20,'FontWeight','bold','FontColor',[0.12 0.12 0.25]);
    uipanel(content,'Position',[0 542 W 2], ...
        'BackgroundColor',[0.78 0.80 0.90],'BorderType','none');

    uilabel(content,'Text','Customer Name','Position',[20 510 200 20],'FontSize',12,'FontColor',[0.3 0.3 0.3]);
    f_cust = uieditfield(content,'text','Position',[20 482 420 28],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);

    uipanel(content,'Position',[0 474 W 1],'BackgroundColor',[0.82 0.82 0.90],'BorderType','none');

    uilabel(content,'Text','Product','Position',[20 446 200 20],'FontSize',12,'FontColor',[0.3 0.3 0.3]);

    prods = loadProducts(paths);
    prodNames = {'-- Select Product --'};
    for k=1:size(prods,1)
        prodNames{end+1} = sprintf('%s  [Stock: %d]  PHP %.2f', prods{k,2}, prods{k,6}, prods{k,5});
    end
    f_prod = uidropdown(content,'Items',prodNames,'Position',[20 418 500 28],'FontSize',12,'BackgroundColor',[1 1 1]);

    uilabel(content,'Text','Qty','Position',[532 446 60 20],'FontSize',12,'FontColor',[0.3 0.3 0.3]);
    f_qty = uieditfield(content,'numeric','Position',[532 418 80 28],'FontSize',12,'BackgroundColor',[1 1 1],'Limits',[1 Inf],'Value',1,'ValueDisplayFormat','%d');

    uibutton(content,'push','Text','+ Add to List','Position',[626 418 140 28], ...
        'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1],'FontSize',12,'FontWeight','bold','ButtonPushedFcn',@(~,~) addToCart());

    uipanel(content,'Position',[0 410 W 1],'BackgroundColor',[0.82 0.82 0.90],'BorderType','none');

    cart_tbl = uitable(content,'Position',[0 160 W 244]);
    cart_tbl.ColumnName  = {'Product','Category','Qty','Unit Price (PHP)','Total (PHP)'};
    cart_tbl.ColumnWidth = {300,180,80,250,290};
    cart_tbl.RowName = {}; cart_tbl.FontSize = 12;
    cart_tbl.BackgroundColor = [1 1 1; 0.97 0.97 0.99];
    cart_tbl.ForegroundColor = [0.1 0.1 0.1];

    lbl_total = uilabel(content,'Text','Total: PHP 0.00','Position',[20 120 400 28],'FontSize',14,'FontWeight','bold','FontColor',[0.1 0.45 0.25]);

    uibutton(content,'push','Text','Remove Selected','Position',[20 76 150 30], ...
        'BackgroundColor',[1 1 1],'FontColor',[0.75 0.15 0.15],'FontSize',12,'ButtonPushedFcn',@(~,~) removeFromCart());
    uibutton(content,'push','Text','Save Transaction','Position',[W-190 76 170 36], ...
        'BackgroundColor',[0.15 0.6 0.35],'FontColor',[1 1 1],'FontSize',13,'FontWeight','bold','ButtonPushedFcn',@(~,~) saveSale());

    cart = {}; cart_sel = -1;
    cart_tbl.CellSelectionCallback = @(~,e) onCartSel(e);

    function onCartSel(e), if ~isempty(e.Indices), cart_sel=e.Indices(1); end, end

    function addToCart()
        idx = f_prod.ValueIndex-1;
        if idx<1, uialert(fig,'Select a product.','Error'); return; end
        p2 = loadProducts(paths); if idx>size(p2,1), return; end
        p = p2(idx,:); qty = f_qty.Value;
        if qty>p{6}, uialert(fig,sprintf('Only %d in stock.',p{6}),'Stock Error'); return; end
        cart(end+1,:) = {p{2},p{3},qty,p{5},qty*p{5},p{1}};
        refreshCart();
    end

    function removeFromCart()
        if cart_sel<1||cart_sel>size(cart,1), return; end
        cart(cart_sel,:)=[]; cart_sel=-1; refreshCart();
    end

    function refreshCart()
        if isempty(cart), cart_tbl.Data={}; lbl_total.Text='Total: PHP 0.00'; return; end
        n=size(cart,1); td=cell(n,5); tot=0;
        for i=1:n
            td{i,1}=cart{i,1}; td{i,2}=cart{i,2}; td{i,3}=cart{i,3};
            td{i,4}=cart{i,4}; td{i,5}=cart{i,5}; tot=tot+cart{i,5};
        end
        cart_tbl.Data=td; lbl_total.Text=sprintf('Total: PHP %.2f',tot);
    end

    function saveSale()
        cust = strtrim(f_cust.Value);
        if isempty(cust), uialert(fig,'Enter customer name.','Error'); return; end
        if isempty(cart), uialert(fig,'Add items first.','Error'); return; end
        invData = loadInvoiceData(paths);
        if isempty(invData), inv_id='INV0001';
        else, inv_id=sprintf('INV%04d',str2double(invData{end,1}(4:end))+1); end
        dt = datestr(now,'yyyy-mm-dd HH:MM'); tot = 0;
        fid = fopen(paths.sales,'a');
        for i=1:size(cart,1)
            fprintf(fid,'%s,%s,%d,%s,%d,%.2f,%.2f,%s\n', ...
                inv_id,cust,cart{i,6},cart{i,1},cart{i,3},cart{i,4},cart{i,5},dt);
            tot = tot+cart{i,5};
        end
        fclose(fid);
        p2 = loadProducts(paths);
        for i=1:size(cart,1)
            for j=1:size(p2,1)
                if p2{j,1}==cart{i,6}, p2{j,6}=p2{j,6}-cart{i,3}; end
            end
        end
        saveProducts(paths, p2);
        fid = fopen(paths.inv,'a');
        fprintf(fid,'%s,%s,%s,%d,%.2f\n', inv_id, dt, cust, size(cart,1), tot);
        fclose(fid);
        uialert(fig,sprintf('Saved!  Invoice: %s  |  Total: PHP %.2f',inv_id,tot),'Success');
        cart={}; f_cust.Value=''; refreshCart();
    end
end
