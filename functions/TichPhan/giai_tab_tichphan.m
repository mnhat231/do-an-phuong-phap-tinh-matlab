function giai_tab_tichphan(app, soSanh)
    try
        dulieu = strcmp(app.IntSourceDropDown.Value, 'Dữ liệu x, y');
        dong = {'So sánh các phương pháp:'};
        if dulieu
            [x, y] = doc_xy(app.IntXField.Value, app.IntYField.Value);
            h = x(2) - x(1);
            if any(abs(diff(x) - h) > 1e-8*max(1, abs(h))), error('x phải cách đều.'); end
            dong{end+1} = sprintf('Tính trên toàn bộ dữ liệu từ %g đến %g.', x(1), x(end));
        else
            f = tao_ham(app.IntFxField.Value);
            a = app.IntAField.Value; b = app.IntBField.Value; n = app.IntNField.Value;
            if n < 1 || n ~= round(n), error('N phải là số nguyên dương.'); end
            x = linspace(a, b, n+1); h = (b - a)/n; y = f(x);
        end
        if ~isreal(y) || any(~isfinite(y)), error('Hàm không xác định trên đoạn tích phân.'); end
        ten = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8'};
        ham = {@tp_hinh_thang, @tp_simpson13, @tp_simpson38};
        he = [1/2, 1/3, 3/8];
        chon = app.IntMethodDropDown.Value;
        if soSanh, chon = 'So sánh tất cả'; end
        hien = find(strcmp(ten, chon)); tatca = isempty(hien);
        kq = [];
        for i = 1:3
            if ~tatca && i ~= hien, continue; end
            try
                [I, c] = ham{i}(y, h);
                dong{end+1} = sprintf('%s: I = %.10g', ten{i}, I);
                kq = I; C = c; m = i;
            catch ME
                dong{end+1} = sprintf('%s: %s', ten{i}, ME.message);
            end
        end
        if isempty(kq), error(strjoin(dong(2:end), newline)); end
        app.IntCompareArea.Value = dong;
        app.IntResultField.Value = sprintf('%.10g  (%s)', kq, ten{m});
        app.IntTable.Data = [(0:numel(x)-1)' x' y' C' (he(m)*h*C.*y)'];
        ax = app.IntAxes; cla(ax); hold(ax, 'on');
        area(ax, x, y, 'FaceAlpha', 0.25); plot(ax, x, y, '-o', 'LineWidth', 1.5);
        hold(ax, 'off'); title(ax, 'Diện tích tính tích phân');
    catch ME
        bao_loi(app, 'Int', ME.message);
    end
end
