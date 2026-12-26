function dong_goi_mlapp()
% Đóng gói src/DoAnPPT.m thành DoAnPPT.mlapp
% (dùng API nội bộ của App Designer, có thể khác nhau giữa các phiên bản MATLAB)
    root = fileparts(mfilename('fullpath'));
    out  = fullfile(root, 'DoAnPPT.mlapp');
    old  = cd(fullfile(root, 'src'));
    back = onCleanup(@() cd(old));

    code = fileread('DoAnPPT.m', 'Encoding', 'UTF-8');
    code = strrep(code, sprintf('\r'), '');
    lines = cellstr(splitlines(code));

    % Tạo giao diện từ bản sao KHÔNG chạy startupFcn (tránh lưu theme/màu lúc chạy)
    tmp = tempname; mkdir(tmp);
    f = fopen(fullfile(tmp, 'DoAnPPT.m'), 'w', 'n', 'UTF-8');
    fwrite(f, regexprep(code, '[^\n]*runStartupFcn[^\n]*', ''), 'char');
    fclose(f);
    cd(tmp); clear DoAnPPT
    app = DoAnPPT();
    cd(fullfile(root, 'src'));
    app.UIFigure.Visible = 'off';
    names = properties(app);
    for k = 1:numel(names)
        first = find(strcmp(strtrim(lines), ['% Create ' names{k}]), 1) + 1;
        last = first;
        while ~isempty(strtrim(lines{last + 1})), last = last + 1; end
        h = app.(names{k});
        cc = strtrim(lines(first:last));
        cc = cc(~contains(cc, 'createCallbackFcn'));   % App Designer tự sinh các dòng này
        if ~isprop(h, 'DesignTimeProperties'), addprop(h, 'DesignTimeProperties'); end
        h.DesignTimeProperties = struct('CodeName', names{k}, 'GroupId', '', ...
            'ComponentCode', {cc}, ...
            'ImageRelativePath', '', 'DirtyProps', struct());
    end

    % --- SỬA LỖI KẸT %: không lưu app đang chạy vào file thiết kế ---
    drawnow;
    % 1) Callback phải là TÊN hàm (chuỗi), không phải function handle giữ cả app
    tok = regexp(code, 'app\.(\w+)\.(\w+Fcn) = createCallbackFcn\(app, @(\w+)', 'tokens');
    for k = 1:numel(tok)
        app.(tok{k}{1}).(tok{k}{2}) = tok{k}{3};
    end
    % 2) Gỡ thuộc tính do registerApp gắn vào cửa sổ (trỏ tới app đang chạy)
    for p = {'RunningAppInstance', 'RunningInstanceFullFileName'}
        mp = findprop(app.UIFigure, p{1});
        if ~isempty(mp) && isa(mp, 'meta.DynamicProperty'), delete(mp); end
    end

    s = appdesigner.internal.serialization.MLAPPSerializer(out, app.UIFigure);
    s.OverwriteTargetFile = true;
    s.ClassName = 'DoAnPPT';
    s.MatlabCodeText = code;
    a = find(strcmp(strtrim(lines), 'properties (Access = private)'), 1);
    b = find(strcmp(strtrim(lines), '% Callbacks'), 1);
    s.EditableSectionCode = lines(a:b-2);
    s.Callbacks = struct('Name', {'RootRunButtonPushed', 'RootCompareButtonPushed', 'InterpRunButtonPushed', 'InterpCompareButtonPushed', 'RegRunButtonPushed', 'RegCompareButtonPushed', 'DiffRunButtonPushed', 'DiffCompareButtonPushed', 'IntRunButtonPushed', 'IntCompareButtonPushed', 'ThemeButtonPushed'}, ...
        'Code', {{'giai_tab_nghiem(app, false);'; 'applyTheme(app);'}, ...
                 {'giai_tab_nghiem(app, true);'; 'applyTheme(app);'}, ...
                 {'giai_tab_noisuy(app, false);'; 'applyTheme(app);'}, ...
                 {'giai_tab_noisuy(app, true);'; 'applyTheme(app);'}, ...
                 {'giai_tab_hoiquy(app, false);'; 'applyTheme(app);'}, ...
                 {'giai_tab_hoiquy(app, true);'; 'applyTheme(app);'}, ...
                 {'giai_tab_daoham(app, false);'; 'applyTheme(app);'}, ...
                 {'giai_tab_daoham(app, true);'; 'applyTheme(app);'}, ...
                 {'giai_tab_tichphan(app, false);'; 'applyTheme(app);'}, ...
                 {'giai_tab_tichphan(app, true);'; 'applyTheme(app);'}, ...
                 {'app.IsDark = ~app.IsDark;'; 'applyTheme(app);'}});
    s.StartupCallback = struct('Name', 'startupFcn', 'Code', {{'d = fullfile(fileparts(mfilename(''fullpath'')), ''functions'');'; 'if isfolder(d), addpath(genpath(d)); end'; 'applyTheme(app);'}});
    thut = @(c) cellfun(@(x) ['            ' x], c, 'UniformOutput', false);
    for k = 1:numel(s.Callbacks), s.Callbacks(k).Code = thut(s.Callbacks(k).Code); end
    s.StartupCallback.Code = thut(s.StartupCallback.Code);
    s.AppTypeData = struct();
    s.save();
    delete(app);
    fprintf('Da tao: %s\n', out);
end
