function showRegister(paths)
% SHOWREGISTER  Display the create account screen.

    rf = uifigure('Name','Create Account', ...
        'Position',[530 250 360 400],'Color',[1 1 1],'Resize','off');

    uilabel(rf,'Text','Create Account', ...
        'Position',[0 348 360 32],'FontSize',18,'FontWeight','bold', ...
        'FontColor',[0.15 0.15 0.15],'HorizontalAlignment','center');

    uilabel(rf,'Text','Username','Position',[40 308 280 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
    r_u = uieditfield(rf,'text','Position',[40 278 280 30],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);

    uilabel(rf,'Text','Password','Position',[40 238 280 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
    r_p = uieditfield(rf,'text','Position',[40 208 280 30],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);

    uilabel(rf,'Text','Confirm Password','Position',[40 168 280 18],'FontSize',11,'FontColor',[0.4 0.4 0.4]);
    r_p2 = uieditfield(rf,'text','Position',[40 138 280 30],'FontSize',13,'BackgroundColor',[1 1 1],'FontColor',[0.15 0.15 0.15]);

    r_err = uilabel(rf,'Text','','Position',[40 108 280 22],'FontSize',11,'FontColor',[0.8 0.2 0.2],'HorizontalAlignment','center');

    uibutton(rf,'push','Text','Register','Position',[40 58 280 36], ...
        'BackgroundColor',[0.22 0.48 0.9],'FontColor',[1 1 1], ...
        'FontSize',13,'FontWeight','bold','ButtonPushedFcn',@(~,~) doReg());

    function doReg()
        u=strtrim(r_u.Value); p=strtrim(r_p.Value); p2=strtrim(r_p2.Value);
        if isempty(u)||isempty(p), r_err.Text='All fields required.'; return; end
        if ~strcmp(p,p2), r_err.Text='Passwords do not match.'; return; end
        if userExists(paths,u), r_err.Text='Username already taken.'; return; end
        fid=fopen(paths.users,'a'); fprintf(fid,'%s,%s,user\n',u,p); fclose(fid);
        uialert(rf,sprintf('Account "%s" created!',u),'Success');
        close(rf);
    end
end
