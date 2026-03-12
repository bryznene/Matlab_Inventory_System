function showMainApp(paths, username, role)
% SHOWMAINAPP  Build the main window with nav bar and content area.

    isAdmin = strcmp(role,'admin');
    W = 1100; H = 680;

    fig = uifigure('Name','Inventory Management System', ...
        'Position',[80 60 W H],'Color',[1 1 1],'Resize','off');

    % ── NAV BAR (top 50px) ───────────────────────────────
    nav = uipanel(fig,'Position',[0 630 W 50], ...
        'BackgroundColor',[0.18 0.25 0.55],'BorderType','none');

    uilabel(nav,'Text','Inventory System', ...
        'Position',[16 10 200 28],'FontSize',15,'FontWeight','bold','FontColor',[1 1 1]);

    navLabels = {'Home','Categories','Products','Inventory','Sales','Invoices'};
    if isAdmin, navLabels{end+1} = 'Users'; end

    navBtns = {};
    nx = 220;
    for k = 1:numel(navLabels)
        nb = uibutton(nav,'push','Text',navLabels{k}, ...
            'Position',[nx 10 90 28], ...
            'BackgroundColor',[0.18 0.25 0.55],'FontColor',[0.85 0.9 1], ...
            'FontSize',12,'FontWeight','bold');
        lbl = navLabels{k};
        nb.ButtonPushedFcn = @(~,~) switchTab(lbl);
        navBtns{k} = nb;
        nx = nx + 96;
    end

    uilabel(nav,'Text',sprintf('Howdy, %s  |',username), ...
        'Position',[W-200 10 130 28],'FontSize',11, ...
        'FontColor',[0.75 0.8 1],'HorizontalAlignment','right');
    uibutton(nav,'push','Text','Logout', ...
        'Position',[W-64 12 58 26], ...
        'BackgroundColor',[0.85 0.2 0.25],'FontColor',[1 1 1], ...
        'FontSize',11,'ButtonPushedFcn',@(~,~) doLogout());

    % thin accent line under nav
    uipanel(fig,'Position',[0 628 W 2], ...
        'BackgroundColor',[0.13 0.18 0.42],'BorderType','none');

    % ── CONTENT PANEL ────────────────────────────────────
    content = uipanel(fig,'Position',[0 0 W 628], ...
        'BackgroundColor',[1 1 1],'BorderType','none');

    switchTab('Home');

    % ─────────────────────────────────────────────────────
    function switchTab(tab)
        delete(content.Children);
        for k = 1:numel(navBtns)
            if strcmp(navLabels{k},tab)
                navBtns{k}.BackgroundColor = [0.22 0.48 0.9];
                navBtns{k}.FontColor = [1 1 1];
            else
                navBtns{k}.BackgroundColor = [0.18 0.25 0.55];
                navBtns{k}.FontColor = [0.85 0.9 1];
            end
        end
        switch tab
            case 'Home',       showDashboard(content, paths, W);
            case 'Categories', showCategories(content, paths, W, isAdmin, fig);
            case 'Products',   showProducts(content, paths, W, isAdmin, fig);
            case 'Inventory',  showInventory(content, paths, W);
            case 'Sales',      showSales(content, paths, W, fig);
            case 'Invoices',   showInvoices(content, paths, W, isAdmin, fig);
            case 'Users',      showUsers(content, paths, W, username, fig);
        end
    end

    function doLogout()
        c = uiconfirm(fig,'Logout?','Logout', ...
            'Options',{'Logout','Cancel'},'DefaultOption',2,'CancelOption',2);
        if strcmp(c,'Logout'), close(fig); showLogin(paths); end
    end
end
