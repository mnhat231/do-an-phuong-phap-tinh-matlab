function giai_tab_hoiquy(app, soSanh)
    try
        [x, y] = doc_xy(app.RegXField.Value, app.RegYField.Value);
        t = app.RegXqField.Value;
        chon = app.RegMethodDropDown.Value;
        if soSanh, chon = 'So sánh tất cả'; end
        ten = app.RegMethodDropDown.Items;
        ham = {@hq_tuyen_tinh, @hq_mu, @hq_mu_e, @hq_logarit};
        dong = {'So sánh các phương pháp:'}; tot = -Inf;
        for i = 1:4
            if ~any(strcmp(chon, {ten{i}, 'So sánh tất cả'})), continue; end
            try
                [g, s] = ham{i}(x, y);
                e = y - g(x);
                R2 = 1 - sum(e.^2)/sum((y - mean(y)).^2);
                dong{end+1} = sprintf('%s: R² = %.5f | RMSE = %.4g', ten{i}, R2, sqrt(mean(e.^2)));
                if R2 > tot || tot == -Inf, tot = R2; G = g; S = s; TEN = ten{i}; end
            catch ME
                dong{end+1} = sprintf('%s: %s', ten{i}, ME.message);
            end
        end
        if ~exist('G', 'var'), error(strjoin(dong(2:end), newline)); end
        app.RegCompareArea.Value = dong;
        app.RegEqField.Value = sprintf('%s  (%s)', S, TEN);
        yt = G(t);
        if ~isreal(yt) || ~isfinite(yt), error('Giá trị cần dự đoán nằm ngoài miền xác định.'); end
        app.RegResultField.Value = sprintf('%.10g', yt);
        app.RegTable.Data = [(1:numel(x))' x' y' G(x)' (y - G(x))'];
        ax = app.RegAxes; cla(ax); hold(ax, 'on');
        xx = linspace(min(x(1), t), max(x(end), t), 400);
        plot(ax, xx, real(G(xx)), 'LineWidth', 2);
        plot(ax, x, y, 'ko', t, yt, 'rp');
        hold(ax, 'off'); title(ax, 'Hàm hồi quy và dữ liệu');
    catch ME
        app.RegEqField.Value = ''; bao_loi(app, 'Reg', ME.message);
    end
end
