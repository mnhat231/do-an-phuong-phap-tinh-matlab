function bao_loi(app, tab, msg)
    app.([tab 'ResultField']).Value = '';
    app.([tab 'Table']).Data = [];
    app.([tab 'CompareArea']).Value = {msg};
    cla(app.([tab 'Axes']));
    uialert(app.UIFigure, msg, 'Lỗi');
end
