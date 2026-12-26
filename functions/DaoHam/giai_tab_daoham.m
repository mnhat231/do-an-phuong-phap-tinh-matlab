function giai_tab_daoham(app, soSanh)
    try
        t = app.DiffXqField.Value;
        dulieu = strcmp(app.DiffSourceDropDown.Value, 'Dữ liệu x, y');
        if dulieu
            [x, y] = doc_xy(app.DiffXField.Value, app.DiffYField.Value);
            h = x(2) - x(1);
            if any(abs(diff(x) - h) > 1e-8*max(1, abs(h))), error('x phải cách đều.'); end
            [lech, i] = min(abs(x - t));
            if lech > 1e-8*max(1, abs(t)), error('Điểm cần tính phải là một giá trị trong dữ liệu x.'); end
            v = @(k) lay_nut(y, i + k);
        else
            f = tao_ham(app.DiffFxField.Value); h = app.DiffHField.Value;
            if h <= 0, error('Bước h phải lớn hơn 0.'); end
            v = @(k) f(t + k*h);
            e = 1e-3; chuan = (-f(t+2*e) + 8*f(t+e) - 8*f(t-e) + f(t-2*e))/(12*e);
        end
        ten = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'};
        ham = {@dh_tien, @dh_lui, @dh_trung_tam};
        chon = app.DiffMethodDropDown.Value;
        if soSanh, chon = 'So sánh tất cả'; end
        if soSanh, chon = ten{3}; end
        bac = 1 + strcmp(app.DiffOrderDropDown.Value, 'O(h^2)');
        bang = cell(0, 4); dong = {'So sánh các phương pháp:'}; kq = NaN;
        for i = 1:3
            if ~soSanh && ~strcmp(chon, ten{i}), continue; end
            for b = 1:2
                if i == 3 && b == 1, continue; end
                try
                    d = ham{i}(v, h, b);
                    if dulieu, ss = '-'; else, ss = sprintf('%.3e', abs(d - chuan)); end
                    nhan = sprintf('O(h^%d)', b);
                    bang(end+1, :) = {ten{i}, nhan, d, ss};
                    dong{end+1} = sprintf('%s %s: %.8g', ten{i}, nhan, d);
                    if strcmp(chon, ten{i}) && (b == bac || i == 3), kq = d; end
                catch ME
                    dong{end+1} = sprintf('%s O(h^%d): %s', ten{i}, b, ME.message);
                end
            end
        end
        if isnan(kq), error('Không tính được với phương pháp đã chọn tại điểm này.'); end
        app.DiffResultField.Value = sprintf('%.10g', kq);
        app.DiffCompareArea.Value = dong;
        app.DiffTable.Data = bang;
        ax = app.DiffAxes; cla(ax); hold(ax, 'on');
        if dulieu
            plot(ax, x, y, '-o'); y0 = y(i*0 + find(abs(x - t) < 1e-6, 1));
        else
            xx = linspace(t - 5*h, t + 5*h, 300); plot(ax, xx, real(f(xx)), 'LineWidth', 2); y0 = f(t);
        end
        plot(ax, t + [-2 2]*h, y0 + kq*[-2 2]*h, '--', t, y0, 'rp');
        hold(ax, 'off'); title(ax, 'Tiếp tuyến tại điểm cần tính');
    catch ME
        bao_loi(app, 'Diff', ME.message);
    end
end
