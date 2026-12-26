function giai_tab_nghiem(app, soSanh)
    try
        f = tao_ham(app.RootFxField.Value);
        a = app.RootAField.Value; b = app.RootBField.Value; tol = app.RootTolField.Value;
        if a >= b || tol <= 0, error('Cần a < b và sai số > 0.'); end

        ten = {'Chia đôi', 'Lặp', 'Newton (tiếp tuyến)'};
        cot = {{'k','a_k','b_k','c_k','f(c_k)','Sai số'}, {'k','x_k','x_(k+1)','Sai số'}, ...
               {'k','x_k','f(x_k)','f''(x_k)','x_(k+1)','Sai số'}};
        chon = app.RootMethodDropDown.Value;
        if soSanh, chon = 'So sánh tất cả'; end
        if strcmp(chon, 'So sánh tất cả'), ds = 1:3; else, ds = find(strcmp(ten, chon)); end

        kq = struct('i', {}, 'x', {}, 'H', {});
        dong = {'So sánh các phương pháp:'};
        for i = ds
            try
                switch i
                    case 1, [x, H] = chia_doi(f, a, b, tol);
                    case 2, [x, H] = lap_don(tao_ham(app.RootPhiField.Value), (a+b)/2, tol);
                    case 3, [x, H] = newton_tt(f, a, b, tol);
                end
                kq(end+1) = struct('i', i, 'x', x, 'H', H);
                ghiChu = '';
                if x < a - tol || x > b + tol, ghiChu = ' - NGOÀI [a, b]'; end
                dong{end+1} = sprintf('%s: x = %.9f | %d lần lặp | sai số %.2e%s', ...
                    ten{i}, x, size(H,1), H(end,end), ghiChu);
            catch ME
                dong{end+1} = sprintf('%s: %s', ten{i}, ME.message);
            end
        end
        app.RootCompareArea.Value = dong;
        if isempty(kq), error(strjoin(dong(2:end), newline)); end

        % Hiển thị phương pháp ít lần lặp nhất (ưu tiên nghiệm nằm trong [a, b])
        diem = arrayfun(@(r) size(r.H,1) + 1e6*(r.x < a - tol || r.x > b + tol), kq);
        [~, m] = min(diem); r = kq(m);
        app.RootResultField.Value = sprintf('%.10g  (%s)', r.x, ten{r.i});
        app.RootIterField.Value = sprintf('%d', size(r.H,1));
        app.RootTable.Data = [];
        app.RootTable.ColumnName = cot{r.i};
        app.RootTable.Data = r.H;

        ax = app.RootAxes; cla(ax); hold(ax, 'on');
        le = 0.15*(b - a); xx = linspace(a - le, b + le, 400);
        plot(ax, xx, real(f(xx)), 'LineWidth', 2, 'DisplayName', 'f(x)');
        plot(ax, xx([1 end]), [0 0], '--', 'Color', [0.5 0.5 0.5], 'HandleVisibility', 'off');
        plot(ax, r.x, f(r.x), 'rp', 'MarkerSize', 14, 'MarkerFaceColor', 'r', 'DisplayName', 'Nghiệm');
        hold(ax, 'off'); legend(ax, 'Location', 'northwest'); title(ax, 'Đồ thị f(x)');

        ax = app.RootErrAxes; cla(ax); ax.YScale = 'log'; hold(ax, 'on');
        for j = 1:numel(kq)
            plot(ax, kq(j).H(:,1), max(kq(j).H(:,end), eps), '-o', 'LineWidth', 1.5, ...
                'DisplayName', ten{kq(j).i});
        end
        hold(ax, 'off'); legend(ax, 'Location', 'northeast'); title(ax, 'Sai số theo bước lặp');
    catch ME
        app.RootResultField.Value = ''; app.RootIterField.Value = '';
        app.RootTable.Data = []; cla(app.RootAxes); cla(app.RootErrAxes);
        uialert(app.UIFigure, ME.message, 'Lỗi');
    end
end
