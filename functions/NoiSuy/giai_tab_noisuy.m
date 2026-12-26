function giai_tab_noisuy(app, soSanh)
    try
        [x, y] = doc_xy(app.InterpXField.Value, app.InterpYField.Value);
        t = app.InterpXqField.Value;
        pn = ns_newton(x, y); pl = ns_lagrange(x, y);
        p = pn;
        if strcmp(app.InterpMethodDropDown.Value, 'Lagrange'), p = pl; end
        s = '';
        for k = 1:numel(p)
            s = [s sprintf('%+.6g*x^%d ', p(k), numel(p)-k)];
        end
        app.InterpPolyField.Value = strtrim(s);
        app.InterpResultField.Value = sprintf('%.10g', polyval(p, t));
        dong = {'So sánh các phương pháp:', sprintf('Newton: P(%g) = %.10g', t, polyval(pn, t)), ...
            sprintf('Lagrange: L(%g) = %.10g', t, polyval(pl, t)), ...
            sprintf('Chênh lệch: %.2e', abs(polyval(pn, t) - polyval(pl, t)))};
        if t < x(1) || t > x(end), dong{end+1} = 'Lưu ý: đang ngoại suy.'; end
        if ~soSanh
            k = 2 + strcmp(app.InterpMethodDropDown.Value, 'Lagrange');
            dong = [{'Kết quả:'}, dong(k), dong(5:end)];
        end
        app.InterpCompareArea.Value = dong;
        app.InterpTable.Data = [(1:numel(x))' x' y' polyval(pn, x)' polyval(pl, x)'];
        ax = app.InterpAxes; cla(ax); hold(ax, 'on');
        xx = linspace(min(x(1), t), max(x(end), t), 400);
        plot(ax, xx, polyval(p, xx), 'LineWidth', 2);
        if soSanh, plot(ax, xx, polyval(pn, xx), '-', xx, polyval(pl, xx), '--', 'LineWidth', 2); end
        plot(ax, x, y, 'ko', t, polyval(p, t), 'rp');
        hold(ax, 'off'); title(ax, 'Đa thức nội suy và dữ liệu');
    catch ME
        app.InterpPolyField.Value = ''; bao_loi(app, 'Interp', ME.message);
    end
end
