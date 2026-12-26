classdef DoAnPPT < matlab.apps.AppBase

    properties (Access = public)
        UIFigure
        HeaderGrid
        HeaderTitle
        ThemeButton
        MainGrid
        TabGroup
        RootTab
        RootGrid
        RootInPanel
        RootInGrid
        RootFxLabel
        RootFxField
        RootALabel
        RootAField
        RootBLabel
        RootBField
        RootTolLabel
        RootTolField
        RootMethodLabel
        RootMethodDropDown
        RootPhiLabel
        RootPhiField
        RootRunButton
        RootCompareButton
        RootOutGrid
        RootAxes
        RootResultLabel
        RootResultField
        RootIterLabel
        RootIterField
        InterpTab
        InterpGrid
        InterpInPanel
        InterpInGrid
        InterpXLabel
        InterpXField
        InterpYLabel
        InterpYField
        InterpMethodLabel
        InterpMethodDropDown
        InterpXqLabel
        InterpXqField
        InterpRunButton
        InterpCompareButton
        InterpOutGrid
        InterpAxes
        InterpPolyLabel
        InterpPolyField
        InterpResultLabel
        InterpResultField
        RegTab
        RegGrid
        RegInPanel
        RegInGrid
        RegXLabel
        RegXField
        RegYLabel
        RegYField
        RegMethodLabel
        RegMethodDropDown
        RegXqLabel
        RegXqField
        RegRunButton
        RegCompareButton
        RegOutGrid
        RegAxes
        RegEqLabel
        RegEqField
        RegResultLabel
        RegResultField
        DiffTab
        DiffGrid
        DiffInPanel
        DiffInGrid
        DiffSourceLabel
        DiffSourceDropDown
        DiffXLabel
        DiffXField
        DiffYLabel
        DiffYField
        DiffFxLabel
        DiffFxField
        DiffHLabel
        DiffHField
        DiffMethodLabel
        DiffMethodDropDown
        DiffOrderLabel
        DiffOrderDropDown
        DiffXqLabel
        DiffXqField
        DiffRunButton
        DiffCompareButton
        DiffOutGrid
        DiffAxes
        DiffResultLabel
        DiffResultField
        IntTab
        IntGrid
        IntInPanel
        IntInGrid
        IntSourceLabel
        IntSourceDropDown
        IntXLabel
        IntXField
        IntYLabel
        IntYField
        IntFxLabel
        IntFxField
        IntMethodLabel
        IntMethodDropDown
        IntALabel
        IntAField
        IntBLabel
        IntBField
        IntNLabel
        IntNField
        IntRunButton
        IntCompareButton
        IntOutGrid
        IntAxes
        IntResultLabel
        IntResultField
        RootCompareArea
        RootTable
        RootErrAxes
        InterpCompareArea
        InterpTable
        RegCompareArea
        RegTable
        DiffCompareArea
        DiffTable
        IntCompareArea
        IntTable
        TeamTab
        TeamGrid
        TeamTitle
        TeamTable
        TeamIntro
        MemberLabel
        FeatureLabel
        FeatureTable
    end

    properties (Access = private)
        IsDark = false
    end

    %% Theme
    methods (Access = private)

        function applyTheme(app)
            if app.IsDark
                bg = [0.09 0.11 0.16]; box = [0.15 0.18 0.25]; fg = [0.92 0.94 0.97];
                card = [0.14 0.24 0.40]; mode = 'dark';
                app.ThemeButton.Text = 'Light';
            else
                bg = [0.95 0.96 0.98]; box = [1 1 1]; fg = [0.06 0.17 0.37];
                card = [0.91 0.95 1.00]; mode = 'light';
                app.ThemeButton.Text = 'Dark';
            end
            app.UIFigure.Color = bg;
            % theme() (R2025a+) moi doi duoc mau thanh tab
            tabText = [0.10 0.10 0.10];
            if exist('theme') > 0
                theme(app.UIFigure, mode);
                tabText = fg;
            end
            names = properties(app);
            for k = 1:numel(names)
                h = app.(names{k});
                if isequal(h, app.HeaderGrid) || isequal(h, app.HeaderTitle)
                    continue
                end
                switch class(h)
                    case {'matlab.ui.container.GridLayout'}
                        h.BackgroundColor = bg;
                    case 'matlab.ui.container.Tab'
                        h.BackgroundColor = bg;
                        h.ForegroundColor = tabText;
                    case 'matlab.ui.container.Panel'
                        h.BackgroundColor = bg;
                        h.ForegroundColor = fg;
                    case 'matlab.ui.control.Label'
                        h.FontColor = fg;
                    case {'matlab.ui.control.EditField', 'matlab.ui.control.NumericEditField', 'matlab.ui.control.DropDown', 'matlab.ui.control.TextArea'}
                        h.BackgroundColor = box;
                        h.FontColor = fg;
                        if isprop(h, 'Editable') && strcmp(class(h), 'matlab.ui.control.EditField') && ~h.Editable
                            h.BackgroundColor = card;
                        end
                    case 'matlab.ui.control.Table'
                        h.BackgroundColor = box;
                        h.ForegroundColor = fg;
                    case 'matlab.ui.control.UIAxes'
                        h.BackgroundColor = bg;
                        h.Color = box;
                        h.XColor = fg;
                        h.YColor = fg;
                        h.GridColor = fg;
                        h.Title.Color = fg;
                end
            end
        end
    end

    % Callbacks
    methods (Access = private)

        function startupFcn(app)
            d = fullfile(fileparts(mfilename('fullpath')), 'functions');
            if isfolder(d), addpath(genpath(d)); end
            applyTheme(app);
        end

        function RootRunButtonPushed(app, event)
            giai_tab_nghiem(app, false);
            applyTheme(app);
        end

        function InterpRunButtonPushed(app, event)
            giai_tab_noisuy(app, false);
            applyTheme(app);
        end

        function RegRunButtonPushed(app, event)
            giai_tab_hoiquy(app, false);
            applyTheme(app);
        end

        function DiffRunButtonPushed(app, event)
            giai_tab_daoham(app, false);
            applyTheme(app);
        end

        function IntRunButtonPushed(app, event)
            giai_tab_tichphan(app, false);
            applyTheme(app);
        end

        function RootCompareButtonPushed(app, event)
            giai_tab_nghiem(app, true);
            applyTheme(app);
        end

        function InterpCompareButtonPushed(app, event)
            giai_tab_noisuy(app, true);
            applyTheme(app);
        end

        function RegCompareButtonPushed(app, event)
            giai_tab_hoiquy(app, true);
            applyTheme(app);
        end

        function DiffCompareButtonPushed(app, event)
            giai_tab_daoham(app, true);
            applyTheme(app);
        end

        function IntCompareButtonPushed(app, event)
            giai_tab_tichphan(app, true);
            applyTheme(app);
        end

        function ThemeButtonPushed(app, event)
            app.IsDark = ~app.IsDark;
            applyTheme(app);
        end
    end

    methods (Access = private)

        function createComponents(app)

            % Create UIFigure
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 80 1050 640];
            app.UIFigure.Name = 'Đồ án Phương pháp tính';

            % Create MainGrid
            app.MainGrid = uigridlayout(app.UIFigure);
            app.MainGrid.ColumnWidth = {'1x'};
            app.MainGrid.RowHeight = {56, '1x'};
            app.MainGrid.Padding = [0 0 0 0];
            app.MainGrid.RowSpacing = 0;

            % Create HeaderGrid
            app.HeaderGrid = uigridlayout(app.MainGrid);
            app.HeaderGrid.ColumnWidth = {'1x', 150};
            app.HeaderGrid.RowHeight = {'1x'};
            app.HeaderGrid.BackgroundColor = [0.06 0.17 0.37];
            app.HeaderGrid.Layout.Row = 1;
            app.HeaderGrid.Layout.Column = 1;

            % Create HeaderTitle
            app.HeaderTitle = uilabel(app.HeaderGrid);
            app.HeaderTitle.Text = 'ĐỒ ÁN THỰC HÀNH PHƯƠNG PHÁP TÍNH - KHOA ĐIỆN TỬ VIỄN THÔNG, ĐẠI HỌC KHOA HỌC TỰ NHIÊN';
            app.HeaderTitle.WordWrap = 'on';
            app.HeaderTitle.FontSize = 16;
            app.HeaderTitle.FontWeight = 'bold';
            app.HeaderTitle.FontColor = [1 1 1];
            app.HeaderTitle.Layout.Row = 1;
            app.HeaderTitle.Layout.Column = 1;

            % Create ThemeButton
            app.ThemeButton = uibutton(app.HeaderGrid, 'push');
            app.ThemeButton.ButtonPushedFcn = createCallbackFcn(app, @ThemeButtonPushed, true);
            app.ThemeButton.Text = 'Dark';
            app.ThemeButton.BackgroundColor = [0.13 0.27 0.52];
            app.ThemeButton.FontColor = [1 1 1];
            app.ThemeButton.FontWeight = 'bold';
            app.ThemeButton.Layout.Row = 1;
            app.ThemeButton.Layout.Column = 2;

            % Create TabGroup
            app.TabGroup = uitabgroup(app.MainGrid);
            app.TabGroup.Layout.Row = 2;
            app.TabGroup.Layout.Column = 1;

            % Create RootTab
            app.RootTab = uitab(app.TabGroup);
            app.RootTab.Title = '1. Nghiệm';

            % Create RootGrid
            app.RootGrid = uigridlayout(app.RootTab);
            app.RootGrid.ColumnWidth = {370, '1x'};
            app.RootGrid.RowHeight = {'1x'};

            % Create RootInPanel
            app.RootInPanel = uipanel(app.RootGrid);
            app.RootInPanel.Title = 'Dữ liệu vào';
            app.RootInPanel.Layout.Row = 1;
            app.RootInPanel.Layout.Column = 1;

            % Create RootInGrid
            app.RootInGrid = uigridlayout(app.RootInPanel);
            app.RootInGrid.ColumnWidth = {130, '1x'};
            app.RootInGrid.RowHeight = {26, 26, 26, 26, 26, 26, 26, 26, '1x'};
            app.RootInGrid.Scrollable = 'on';

            % Create RootFxLabel
            app.RootFxLabel = uilabel(app.RootInGrid);
            app.RootFxLabel.Text = 'Phương trình f(x)';
            app.RootFxLabel.Layout.Row = 1;
            app.RootFxLabel.Layout.Column = 1;

            % Create RootFxField
            app.RootFxField = uieditfield(app.RootInGrid, 'text');
            app.RootFxField.Value = 'x^3 - x - 2';
            app.RootFxField.Layout.Row = 1;
            app.RootFxField.Layout.Column = 2;

            % Create RootALabel
            app.RootALabel = uilabel(app.RootInGrid);
            app.RootALabel.Text = 'Cận a';
            app.RootALabel.Layout.Row = 2;
            app.RootALabel.Layout.Column = 1;

            % Create RootAField
            app.RootAField = uieditfield(app.RootInGrid, 'numeric');
            app.RootAField.Value = 1;
            app.RootAField.Layout.Row = 2;
            app.RootAField.Layout.Column = 2;

            % Create RootBLabel
            app.RootBLabel = uilabel(app.RootInGrid);
            app.RootBLabel.Text = 'Cận b';
            app.RootBLabel.Layout.Row = 3;
            app.RootBLabel.Layout.Column = 1;

            % Create RootBField
            app.RootBField = uieditfield(app.RootInGrid, 'numeric');
            app.RootBField.Value = 2;
            app.RootBField.Layout.Row = 3;
            app.RootBField.Layout.Column = 2;

            % Create RootTolLabel
            app.RootTolLabel = uilabel(app.RootInGrid);
            app.RootTolLabel.Text = 'Sai số cho phép';
            app.RootTolLabel.Layout.Row = 4;
            app.RootTolLabel.Layout.Column = 1;

            % Create RootTolField
            app.RootTolField = uieditfield(app.RootInGrid, 'numeric');
            app.RootTolField.Value = 1e-6;
            app.RootTolField.Layout.Row = 4;
            app.RootTolField.Layout.Column = 2;

            % Create RootMethodLabel
            app.RootMethodLabel = uilabel(app.RootInGrid);
            app.RootMethodLabel.Text = 'Phương pháp';
            app.RootMethodLabel.Layout.Row = 5;
            app.RootMethodLabel.Layout.Column = 1;

            % Create RootMethodDropDown
            app.RootMethodDropDown = uidropdown(app.RootInGrid);
            app.RootMethodDropDown.Items = {'Chia đôi', 'Lặp', 'Newton (tiếp tuyến)'};
            app.RootMethodDropDown.Layout.Row = 5;
            app.RootMethodDropDown.Layout.Column = 2;

            % Create RootPhiLabel
            app.RootPhiLabel = uilabel(app.RootInGrid);
            app.RootPhiLabel.Text = 'Hàm lặp φ(x)';
            app.RootPhiLabel.Layout.Row = 6;
            app.RootPhiLabel.Layout.Column = 1;

            % Create RootPhiField
            app.RootPhiField = uieditfield(app.RootInGrid, 'text');
            app.RootPhiField.Value = '(x + 2)^(1/3)';
            app.RootPhiField.Layout.Row = 6;
            app.RootPhiField.Layout.Column = 2;

            % Create RootRunButton
            app.RootRunButton = uibutton(app.RootInGrid, 'push');
            app.RootRunButton.ButtonPushedFcn = createCallbackFcn(app, @RootRunButtonPushed, true);
            app.RootRunButton.Text = 'Tính toán';
            app.RootRunButton.BackgroundColor = [0.1 0.4 0.75];
            app.RootRunButton.FontColor = [1 1 1];
            app.RootRunButton.FontWeight = 'bold';
            app.RootRunButton.Layout.Row = 7;
            app.RootRunButton.Layout.Column = [1 2];

            % Create RootOutGrid
            app.RootOutGrid = uigridlayout(app.RootGrid);
            app.RootOutGrid.ColumnWidth = {'1x', '1x'};
            app.RootOutGrid.RowHeight = {22, 40, '2x', '1x'};
            app.RootOutGrid.Layout.Row = 1;
            app.RootOutGrid.Layout.Column = 2;

            % Create RootAxes
            app.RootAxes = uiaxes(app.RootOutGrid);
            app.RootAxes.XGrid = 'on';
            app.RootAxes.YGrid = 'on';
            app.RootAxes.Box = 'on';
            app.RootAxes.Layout.Row = 3;
            app.RootAxes.Layout.Column = 1;

            % Create RootResultLabel
            app.RootResultLabel = uilabel(app.RootOutGrid);
            app.RootResultLabel.Text = 'Kết quả nghiệm';
            app.RootResultLabel.Layout.Row = 1;
            app.RootResultLabel.Layout.Column = 1;

            % Create RootResultField
            app.RootResultField = uieditfield(app.RootOutGrid, 'text');
            app.RootResultField.Editable = 'off';
            app.RootResultField.Layout.Row = 2;
            app.RootResultField.Layout.Column = 1;
            app.RootResultField.FontSize = 16;
            app.RootResultField.FontWeight = 'bold';

            % Create RootIterLabel
            app.RootIterLabel = uilabel(app.RootOutGrid);
            app.RootIterLabel.Text = 'Số lần lặp';
            app.RootIterLabel.Layout.Row = 1;
            app.RootIterLabel.Layout.Column = 2;

            % Create RootIterField
            app.RootIterField = uieditfield(app.RootOutGrid, 'text');
            app.RootIterField.Editable = 'off';
            app.RootIterField.Layout.Row = 2;
            app.RootIterField.Layout.Column = 2;
            app.RootIterField.FontSize = 16;
            app.RootIterField.FontWeight = 'bold';

            % Create RootCompareButton
            app.RootCompareButton = uibutton(app.RootInGrid, 'push');
            app.RootCompareButton.ButtonPushedFcn = createCallbackFcn(app, @RootCompareButtonPushed, true);
            app.RootCompareButton.Text = 'So sánh tất cả';
            app.RootCompareButton.BackgroundColor = [0.88 0.91 1];
            app.RootCompareButton.FontColor = [0.06 0.17 0.37];
            app.RootCompareButton.FontWeight = 'bold';
            app.RootCompareButton.Layout.Row = 8;
            app.RootCompareButton.Layout.Column = [1 2];

            % Create RootCompareArea
            app.RootCompareArea = uitextarea(app.RootInGrid);
            app.RootCompareArea.Editable = 'off';
            app.RootCompareArea.Value = {'So sánh các phương pháp:'};
            app.RootCompareArea.Layout.Row = 9;
            app.RootCompareArea.Layout.Column = [1 2];

            % Create RootTable
            app.RootTable = uitable(app.RootOutGrid);
            app.RootTable.ColumnName = {'Lần lặp k'; 'a_k'; 'b_k'; 'c_k'; 'f(c_k)'; 'Sai số'};
            app.RootTable.RowName = {};
            app.RootTable.Layout.Row = 4;
            app.RootTable.Layout.Column = [1 2];

            % Create RootErrAxes
            app.RootErrAxes = uiaxes(app.RootOutGrid);
            app.RootErrAxes.XGrid = 'on';
            app.RootErrAxes.YGrid = 'on';
            app.RootErrAxes.Box = 'on';
            app.RootErrAxes.Layout.Row = 3;
            app.RootErrAxes.Layout.Column = 2;

            % Create InterpTab
            app.InterpTab = uitab(app.TabGroup);
            app.InterpTab.Title = '2. Nội suy';

            % Create InterpGrid
            app.InterpGrid = uigridlayout(app.InterpTab);
            app.InterpGrid.ColumnWidth = {370, '1x'};
            app.InterpGrid.RowHeight = {'1x'};

            % Create InterpInPanel
            app.InterpInPanel = uipanel(app.InterpGrid);
            app.InterpInPanel.Title = 'Dữ liệu vào';
            app.InterpInPanel.Layout.Row = 1;
            app.InterpInPanel.Layout.Column = 1;

            % Create InterpInGrid
            app.InterpInGrid = uigridlayout(app.InterpInPanel);
            app.InterpInGrid.ColumnWidth = {130, '1x'};
            app.InterpInGrid.RowHeight = {26, 26, 26, 26, 26, 26, '1x'};
            app.InterpInGrid.Scrollable = 'on';

            % Create InterpXLabel
            app.InterpXLabel = uilabel(app.InterpInGrid);
            app.InterpXLabel.Text = 'Dữ liệu x';
            app.InterpXLabel.Layout.Row = 1;
            app.InterpXLabel.Layout.Column = 1;

            % Create InterpXField
            app.InterpXField = uieditfield(app.InterpInGrid, 'text');
            app.InterpXField.Value = '1 2 3 4 5';
            app.InterpXField.Layout.Row = 1;
            app.InterpXField.Layout.Column = 2;

            % Create InterpYLabel
            app.InterpYLabel = uilabel(app.InterpInGrid);
            app.InterpYLabel.Text = 'Dữ liệu y';
            app.InterpYLabel.Layout.Row = 2;
            app.InterpYLabel.Layout.Column = 1;

            % Create InterpYField
            app.InterpYField = uieditfield(app.InterpInGrid, 'text');
            app.InterpYField.Value = '2.1 3.9 6.2 7.8 10.1';
            app.InterpYField.Layout.Row = 2;
            app.InterpYField.Layout.Column = 2;

            % Create InterpMethodLabel
            app.InterpMethodLabel = uilabel(app.InterpInGrid);
            app.InterpMethodLabel.Text = 'Phương pháp';
            app.InterpMethodLabel.Layout.Row = 3;
            app.InterpMethodLabel.Layout.Column = 1;

            % Create InterpMethodDropDown
            app.InterpMethodDropDown = uidropdown(app.InterpInGrid);
            app.InterpMethodDropDown.Items = {'Newton', 'Lagrange'};
            app.InterpMethodDropDown.Layout.Row = 3;
            app.InterpMethodDropDown.Layout.Column = 2;

            % Create InterpXqLabel
            app.InterpXqLabel = uilabel(app.InterpInGrid);
            app.InterpXqLabel.Text = 'Giá trị cần nội suy';
            app.InterpXqLabel.Layout.Row = 4;
            app.InterpXqLabel.Layout.Column = 1;

            % Create InterpXqField
            app.InterpXqField = uieditfield(app.InterpInGrid, 'numeric');
            app.InterpXqField.Value = 2.5;
            app.InterpXqField.Layout.Row = 4;
            app.InterpXqField.Layout.Column = 2;

            % Create InterpRunButton
            app.InterpRunButton = uibutton(app.InterpInGrid, 'push');
            app.InterpRunButton.ButtonPushedFcn = createCallbackFcn(app, @InterpRunButtonPushed, true);
            app.InterpRunButton.Text = 'Tính toán';
            app.InterpRunButton.BackgroundColor = [0.1 0.4 0.75];
            app.InterpRunButton.FontColor = [1 1 1];
            app.InterpRunButton.FontWeight = 'bold';
            app.InterpRunButton.Layout.Row = 5;
            app.InterpRunButton.Layout.Column = [1 2];

            % Create InterpOutGrid
            app.InterpOutGrid = uigridlayout(app.InterpGrid);
            app.InterpOutGrid.ColumnWidth = {'1x', '1x'};
            app.InterpOutGrid.RowHeight = {22, 40, '2x', '1x'};
            app.InterpOutGrid.Layout.Row = 1;
            app.InterpOutGrid.Layout.Column = 2;

            % Create InterpAxes
            app.InterpAxes = uiaxes(app.InterpOutGrid);
            app.InterpAxes.XGrid = 'on';
            app.InterpAxes.YGrid = 'on';
            app.InterpAxes.Box = 'on';
            app.InterpAxes.Layout.Row = 3;
            app.InterpAxes.Layout.Column = [1 2];

            % Create InterpPolyLabel
            app.InterpPolyLabel = uilabel(app.InterpOutGrid);
            app.InterpPolyLabel.Text = 'Đa thức nội suy';
            app.InterpPolyLabel.Layout.Row = 1;
            app.InterpPolyLabel.Layout.Column = 1;

            % Create InterpPolyField
            app.InterpPolyField = uieditfield(app.InterpOutGrid, 'text');
            app.InterpPolyField.Editable = 'off';
            app.InterpPolyField.Layout.Row = 2;
            app.InterpPolyField.Layout.Column = 1;
            app.InterpPolyField.FontSize = 16;
            app.InterpPolyField.FontWeight = 'bold';

            % Create InterpResultLabel
            app.InterpResultLabel = uilabel(app.InterpOutGrid);
            app.InterpResultLabel.Text = 'Kết quả nội suy';
            app.InterpResultLabel.Layout.Row = 1;
            app.InterpResultLabel.Layout.Column = 2;

            % Create InterpResultField
            app.InterpResultField = uieditfield(app.InterpOutGrid, 'text');
            app.InterpResultField.Editable = 'off';
            app.InterpResultField.Layout.Row = 2;
            app.InterpResultField.Layout.Column = 2;
            app.InterpResultField.FontSize = 16;
            app.InterpResultField.FontWeight = 'bold';

            % Create InterpCompareButton
            app.InterpCompareButton = uibutton(app.InterpInGrid, 'push');
            app.InterpCompareButton.ButtonPushedFcn = createCallbackFcn(app, @InterpCompareButtonPushed, true);
            app.InterpCompareButton.Text = 'So sánh tất cả';
            app.InterpCompareButton.BackgroundColor = [0.88 0.91 1];
            app.InterpCompareButton.FontColor = [0.06 0.17 0.37];
            app.InterpCompareButton.FontWeight = 'bold';
            app.InterpCompareButton.Layout.Row = 6;
            app.InterpCompareButton.Layout.Column = [1 2];

            % Create InterpCompareArea
            app.InterpCompareArea = uitextarea(app.InterpInGrid);
            app.InterpCompareArea.Editable = 'off';
            app.InterpCompareArea.Value = {'So sánh các phương pháp:'};
            app.InterpCompareArea.Layout.Row = 7;
            app.InterpCompareArea.Layout.Column = [1 2];

            % Create InterpTable
            app.InterpTable = uitable(app.InterpOutGrid);
            app.InterpTable.ColumnName = {'i'; 'x_i'; 'y_i'; 'Newton P(x_i)'; 'Lagrange L(x_i)'};
            app.InterpTable.RowName = {};
            app.InterpTable.Layout.Row = 4;
            app.InterpTable.Layout.Column = [1 2];

            % Create RegTab
            app.RegTab = uitab(app.TabGroup);
            app.RegTab.Title = '3. Hồi quy';

            % Create RegGrid
            app.RegGrid = uigridlayout(app.RegTab);
            app.RegGrid.ColumnWidth = {370, '1x'};
            app.RegGrid.RowHeight = {'1x'};

            % Create RegInPanel
            app.RegInPanel = uipanel(app.RegGrid);
            app.RegInPanel.Title = 'Dữ liệu vào';
            app.RegInPanel.Layout.Row = 1;
            app.RegInPanel.Layout.Column = 1;

            % Create RegInGrid
            app.RegInGrid = uigridlayout(app.RegInPanel);
            app.RegInGrid.ColumnWidth = {130, '1x'};
            app.RegInGrid.RowHeight = {26, 26, 26, 26, 26, 26, '1x'};
            app.RegInGrid.Scrollable = 'on';

            % Create RegXLabel
            app.RegXLabel = uilabel(app.RegInGrid);
            app.RegXLabel.Text = 'Dữ liệu x';
            app.RegXLabel.Layout.Row = 1;
            app.RegXLabel.Layout.Column = 1;

            % Create RegXField
            app.RegXField = uieditfield(app.RegInGrid, 'text');
            app.RegXField.Value = '1 2 3 4 5';
            app.RegXField.Layout.Row = 1;
            app.RegXField.Layout.Column = 2;

            % Create RegYLabel
            app.RegYLabel = uilabel(app.RegInGrid);
            app.RegYLabel.Text = 'Dữ liệu y';
            app.RegYLabel.Layout.Row = 2;
            app.RegYLabel.Layout.Column = 1;

            % Create RegYField
            app.RegYField = uieditfield(app.RegInGrid, 'text');
            app.RegYField.Value = '2.1 3.9 6.2 7.8 10.1';
            app.RegYField.Layout.Row = 2;
            app.RegYField.Layout.Column = 2;

            % Create RegMethodLabel
            app.RegMethodLabel = uilabel(app.RegInGrid);
            app.RegMethodLabel.Text = 'Phương pháp';
            app.RegMethodLabel.Layout.Row = 3;
            app.RegMethodLabel.Layout.Column = 1;

            % Create RegMethodDropDown
            app.RegMethodDropDown = uidropdown(app.RegInGrid);
            app.RegMethodDropDown.Items = {'Tuyến tính', 'Hàm mũ (y = a·x^b)', 'Mũ e (y = a·e^(bx))', 'Logarit'};
            app.RegMethodDropDown.Layout.Row = 3;
            app.RegMethodDropDown.Layout.Column = 2;

            % Create RegXqLabel
            app.RegXqLabel = uilabel(app.RegInGrid);
            app.RegXqLabel.Text = 'Giá trị cần dự đoán';
            app.RegXqLabel.Layout.Row = 4;
            app.RegXqLabel.Layout.Column = 1;

            % Create RegXqField
            app.RegXqField = uieditfield(app.RegInGrid, 'numeric');
            app.RegXqField.Value = 6;
            app.RegXqField.Layout.Row = 4;
            app.RegXqField.Layout.Column = 2;

            % Create RegRunButton
            app.RegRunButton = uibutton(app.RegInGrid, 'push');
            app.RegRunButton.ButtonPushedFcn = createCallbackFcn(app, @RegRunButtonPushed, true);
            app.RegRunButton.Text = 'Tính toán';
            app.RegRunButton.BackgroundColor = [0.1 0.4 0.75];
            app.RegRunButton.FontColor = [1 1 1];
            app.RegRunButton.FontWeight = 'bold';
            app.RegRunButton.Layout.Row = 5;
            app.RegRunButton.Layout.Column = [1 2];

            % Create RegOutGrid
            app.RegOutGrid = uigridlayout(app.RegGrid);
            app.RegOutGrid.ColumnWidth = {'1x', '1x'};
            app.RegOutGrid.RowHeight = {22, 40, '2x', '1x'};
            app.RegOutGrid.Layout.Row = 1;
            app.RegOutGrid.Layout.Column = 2;

            % Create RegAxes
            app.RegAxes = uiaxes(app.RegOutGrid);
            app.RegAxes.XGrid = 'on';
            app.RegAxes.YGrid = 'on';
            app.RegAxes.Box = 'on';
            app.RegAxes.Layout.Row = 3;
            app.RegAxes.Layout.Column = [1 2];

            % Create RegEqLabel
            app.RegEqLabel = uilabel(app.RegOutGrid);
            app.RegEqLabel.Text = 'Phương trình hồi quy';
            app.RegEqLabel.Layout.Row = 1;
            app.RegEqLabel.Layout.Column = 1;

            % Create RegEqField
            app.RegEqField = uieditfield(app.RegOutGrid, 'text');
            app.RegEqField.Editable = 'off';
            app.RegEqField.Layout.Row = 2;
            app.RegEqField.Layout.Column = 1;
            app.RegEqField.FontSize = 16;
            app.RegEqField.FontWeight = 'bold';

            % Create RegResultLabel
            app.RegResultLabel = uilabel(app.RegOutGrid);
            app.RegResultLabel.Text = 'Kết quả dự đoán';
            app.RegResultLabel.Layout.Row = 1;
            app.RegResultLabel.Layout.Column = 2;

            % Create RegResultField
            app.RegResultField = uieditfield(app.RegOutGrid, 'text');
            app.RegResultField.Editable = 'off';
            app.RegResultField.Layout.Row = 2;
            app.RegResultField.Layout.Column = 2;
            app.RegResultField.FontSize = 16;
            app.RegResultField.FontWeight = 'bold';

            % Create RegCompareButton
            app.RegCompareButton = uibutton(app.RegInGrid, 'push');
            app.RegCompareButton.ButtonPushedFcn = createCallbackFcn(app, @RegCompareButtonPushed, true);
            app.RegCompareButton.Text = 'So sánh tất cả';
            app.RegCompareButton.BackgroundColor = [0.88 0.91 1];
            app.RegCompareButton.FontColor = [0.06 0.17 0.37];
            app.RegCompareButton.FontWeight = 'bold';
            app.RegCompareButton.Layout.Row = 6;
            app.RegCompareButton.Layout.Column = [1 2];

            % Create RegCompareArea
            app.RegCompareArea = uitextarea(app.RegInGrid);
            app.RegCompareArea.Editable = 'off';
            app.RegCompareArea.Value = {'So sánh các phương pháp:'};
            app.RegCompareArea.Layout.Row = 7;
            app.RegCompareArea.Layout.Column = [1 2];

            % Create RegTable
            app.RegTable = uitable(app.RegOutGrid);
            app.RegTable.ColumnName = {'i'; 'x_i'; 'y_i'; 'y hồi quy'; 'Sai số'};
            app.RegTable.RowName = {};
            app.RegTable.Layout.Row = 4;
            app.RegTable.Layout.Column = [1 2];

            % Create DiffTab
            app.DiffTab = uitab(app.TabGroup);
            app.DiffTab.Title = '4. Đạo hàm';

            % Create DiffGrid
            app.DiffGrid = uigridlayout(app.DiffTab);
            app.DiffGrid.ColumnWidth = {370, '1x'};
            app.DiffGrid.RowHeight = {'1x'};

            % Create DiffInPanel
            app.DiffInPanel = uipanel(app.DiffGrid);
            app.DiffInPanel.Title = 'Dữ liệu vào';
            app.DiffInPanel.Layout.Row = 1;
            app.DiffInPanel.Layout.Column = 1;

            % Create DiffInGrid
            app.DiffInGrid = uigridlayout(app.DiffInPanel);
            app.DiffInGrid.ColumnWidth = {130, '1x'};
            app.DiffInGrid.RowHeight = {26, 26, 26, 26, 26, 26, 26, 26, 26, 26, '1x'};
            app.DiffInGrid.Scrollable = 'on';

            % Create DiffSourceLabel
            app.DiffSourceLabel = uilabel(app.DiffInGrid);
            app.DiffSourceLabel.Text = 'Nguồn dữ liệu';
            app.DiffSourceLabel.Layout.Row = 1;
            app.DiffSourceLabel.Layout.Column = 1;

            % Create DiffSourceDropDown
            app.DiffSourceDropDown = uidropdown(app.DiffInGrid);
            app.DiffSourceDropDown.Items = {'Dữ liệu x, y', 'Hàm số'};
            app.DiffSourceDropDown.Layout.Row = 1;
            app.DiffSourceDropDown.Layout.Column = 2;

            % Create DiffXLabel
            app.DiffXLabel = uilabel(app.DiffInGrid);
            app.DiffXLabel.Text = 'Dữ liệu x';
            app.DiffXLabel.Layout.Row = 2;
            app.DiffXLabel.Layout.Column = 1;

            % Create DiffXField
            app.DiffXField = uieditfield(app.DiffInGrid, 'text');
            app.DiffXField.Value = '1 2 3 4 5';
            app.DiffXField.Layout.Row = 2;
            app.DiffXField.Layout.Column = 2;

            % Create DiffYLabel
            app.DiffYLabel = uilabel(app.DiffInGrid);
            app.DiffYLabel.Text = 'Dữ liệu y';
            app.DiffYLabel.Layout.Row = 3;
            app.DiffYLabel.Layout.Column = 1;

            % Create DiffYField
            app.DiffYField = uieditfield(app.DiffInGrid, 'text');
            app.DiffYField.Value = '2.1 3.9 6.2 7.8 10.1';
            app.DiffYField.Layout.Row = 3;
            app.DiffYField.Layout.Column = 2;

            % Create DiffFxLabel
            app.DiffFxLabel = uilabel(app.DiffInGrid);
            app.DiffFxLabel.Text = 'Hàm số f(x)';
            app.DiffFxLabel.Layout.Row = 4;
            app.DiffFxLabel.Layout.Column = 1;

            % Create DiffFxField
            app.DiffFxField = uieditfield(app.DiffInGrid, 'text');
            app.DiffFxField.Value = 'exp(x)';
            app.DiffFxField.Layout.Row = 4;
            app.DiffFxField.Layout.Column = 2;

            % Create DiffHLabel
            app.DiffHLabel = uilabel(app.DiffInGrid);
            app.DiffHLabel.Text = 'Bước h';
            app.DiffHLabel.Layout.Row = 5;
            app.DiffHLabel.Layout.Column = 1;

            % Create DiffHField
            app.DiffHField = uieditfield(app.DiffInGrid, 'numeric');
            app.DiffHField.Value = 0.1;
            app.DiffHField.Layout.Row = 5;
            app.DiffHField.Layout.Column = 2;

            % Create DiffMethodLabel
            app.DiffMethodLabel = uilabel(app.DiffInGrid);
            app.DiffMethodLabel.Text = 'Phương pháp';
            app.DiffMethodLabel.Layout.Row = 6;
            app.DiffMethodLabel.Layout.Column = 1;

            % Create DiffMethodDropDown
            app.DiffMethodDropDown = uidropdown(app.DiffInGrid);
            app.DiffMethodDropDown.Items = {'Xấp xỉ tiến', 'Xấp xỉ lùi', 'Xấp xỉ trung tâm'};
            app.DiffMethodDropDown.Layout.Row = 6;
            app.DiffMethodDropDown.Layout.Column = 2;

            % Create DiffOrderLabel
            app.DiffOrderLabel = uilabel(app.DiffInGrid);
            app.DiffOrderLabel.Text = 'Bậc sai số';
            app.DiffOrderLabel.Layout.Row = 7;
            app.DiffOrderLabel.Layout.Column = 1;

            % Create DiffOrderDropDown
            app.DiffOrderDropDown = uidropdown(app.DiffInGrid);
            app.DiffOrderDropDown.Items = {'O(h)', 'O(h^2)'};
            app.DiffOrderDropDown.Layout.Row = 7;
            app.DiffOrderDropDown.Layout.Column = 2;

            % Create DiffXqLabel
            app.DiffXqLabel = uilabel(app.DiffInGrid);
            app.DiffXqLabel.Text = 'Tại x =';
            app.DiffXqLabel.Layout.Row = 8;
            app.DiffXqLabel.Layout.Column = 1;

            % Create DiffXqField
            app.DiffXqField = uieditfield(app.DiffInGrid, 'numeric');
            app.DiffXqField.Value = 3;
            app.DiffXqField.Layout.Row = 8;
            app.DiffXqField.Layout.Column = 2;

            % Create DiffRunButton
            app.DiffRunButton = uibutton(app.DiffInGrid, 'push');
            app.DiffRunButton.ButtonPushedFcn = createCallbackFcn(app, @DiffRunButtonPushed, true);
            app.DiffRunButton.Text = 'Tính toán';
            app.DiffRunButton.BackgroundColor = [0.1 0.4 0.75];
            app.DiffRunButton.FontColor = [1 1 1];
            app.DiffRunButton.FontWeight = 'bold';
            app.DiffRunButton.Layout.Row = 9;
            app.DiffRunButton.Layout.Column = [1 2];

            % Create DiffOutGrid
            app.DiffOutGrid = uigridlayout(app.DiffGrid);
            app.DiffOutGrid.ColumnWidth = {'1x'};
            app.DiffOutGrid.RowHeight = {22, 40, '2x', '1x'};
            app.DiffOutGrid.Layout.Row = 1;
            app.DiffOutGrid.Layout.Column = 2;

            % Create DiffAxes
            app.DiffAxes = uiaxes(app.DiffOutGrid);
            app.DiffAxes.XGrid = 'on';
            app.DiffAxes.YGrid = 'on';
            app.DiffAxes.Box = 'on';
            app.DiffAxes.Layout.Row = 3;
            app.DiffAxes.Layout.Column = 1;

            % Create DiffResultLabel
            app.DiffResultLabel = uilabel(app.DiffOutGrid);
            app.DiffResultLabel.Text = 'Kết quả đạo hàm';
            app.DiffResultLabel.Layout.Row = 1;
            app.DiffResultLabel.Layout.Column = 1;

            % Create DiffResultField
            app.DiffResultField = uieditfield(app.DiffOutGrid, 'text');
            app.DiffResultField.Editable = 'off';
            app.DiffResultField.Layout.Row = 2;
            app.DiffResultField.Layout.Column = 1;
            app.DiffResultField.FontSize = 16;
            app.DiffResultField.FontWeight = 'bold';

            % Create DiffCompareButton
            app.DiffCompareButton = uibutton(app.DiffInGrid, 'push');
            app.DiffCompareButton.ButtonPushedFcn = createCallbackFcn(app, @DiffCompareButtonPushed, true);
            app.DiffCompareButton.Text = 'So sánh tất cả';
            app.DiffCompareButton.BackgroundColor = [0.88 0.91 1];
            app.DiffCompareButton.FontColor = [0.06 0.17 0.37];
            app.DiffCompareButton.FontWeight = 'bold';
            app.DiffCompareButton.Layout.Row = 10;
            app.DiffCompareButton.Layout.Column = [1 2];

            % Create DiffCompareArea
            app.DiffCompareArea = uitextarea(app.DiffInGrid);
            app.DiffCompareArea.Editable = 'off';
            app.DiffCompareArea.Value = {'So sánh các phương pháp:'};
            app.DiffCompareArea.Layout.Row = 11;
            app.DiffCompareArea.Layout.Column = [1 2];

            % Create DiffTable
            app.DiffTable = uitable(app.DiffOutGrid);
            app.DiffTable.ColumnName = {'Phương pháp'; 'Bậc sai số'; 'Đạo hàm'; 'Sai số'};
            app.DiffTable.RowName = {};
            app.DiffTable.Layout.Row = 4;
            app.DiffTable.Layout.Column = 1;

            % Create IntTab
            app.IntTab = uitab(app.TabGroup);
            app.IntTab.Title = '5. Tích phân';

            % Create IntGrid
            app.IntGrid = uigridlayout(app.IntTab);
            app.IntGrid.ColumnWidth = {370, '1x'};
            app.IntGrid.RowHeight = {'1x'};

            % Create IntInPanel
            app.IntInPanel = uipanel(app.IntGrid);
            app.IntInPanel.Title = 'Dữ liệu vào';
            app.IntInPanel.Layout.Row = 1;
            app.IntInPanel.Layout.Column = 1;

            % Create IntInGrid
            app.IntInGrid = uigridlayout(app.IntInPanel);
            app.IntInGrid.ColumnWidth = {130, '1x'};
            app.IntInGrid.RowHeight = {26, 26, 26, 26, 26, 26, 26, 26, 26, 26, '1x'};
            app.IntInGrid.Scrollable = 'on';

            % Create IntSourceLabel
            app.IntSourceLabel = uilabel(app.IntInGrid);
            app.IntSourceLabel.Text = 'Nguồn dữ liệu';
            app.IntSourceLabel.Layout.Row = 1;
            app.IntSourceLabel.Layout.Column = 1;

            % Create IntSourceDropDown
            app.IntSourceDropDown = uidropdown(app.IntInGrid);
            app.IntSourceDropDown.Items = {'Dữ liệu x, y', 'Hàm số'};
            app.IntSourceDropDown.Layout.Row = 1;
            app.IntSourceDropDown.Layout.Column = 2;

            % Create IntXLabel
            app.IntXLabel = uilabel(app.IntInGrid);
            app.IntXLabel.Text = 'Dữ liệu x';
            app.IntXLabel.Layout.Row = 2;
            app.IntXLabel.Layout.Column = 1;

            % Create IntXField
            app.IntXField = uieditfield(app.IntInGrid, 'text');
            app.IntXField.Value = '1 2 3 4 5';
            app.IntXField.Layout.Row = 2;
            app.IntXField.Layout.Column = 2;

            % Create IntYLabel
            app.IntYLabel = uilabel(app.IntInGrid);
            app.IntYLabel.Text = 'Dữ liệu y';
            app.IntYLabel.Layout.Row = 3;
            app.IntYLabel.Layout.Column = 1;

            % Create IntYField
            app.IntYField = uieditfield(app.IntInGrid, 'text');
            app.IntYField.Value = '2.1 3.9 6.2 7.8 10.1';
            app.IntYField.Layout.Row = 3;
            app.IntYField.Layout.Column = 2;

            % Create IntFxLabel
            app.IntFxLabel = uilabel(app.IntInGrid);
            app.IntFxLabel.Text = 'Hàm số f(x)';
            app.IntFxLabel.Layout.Row = 4;
            app.IntFxLabel.Layout.Column = 1;

            % Create IntFxField
            app.IntFxField = uieditfield(app.IntInGrid, 'text');
            app.IntFxField.Value = 'x^2';
            app.IntFxField.Layout.Row = 4;
            app.IntFxField.Layout.Column = 2;

            % Create IntMethodLabel
            app.IntMethodLabel = uilabel(app.IntInGrid);
            app.IntMethodLabel.Text = 'Phương pháp';
            app.IntMethodLabel.Layout.Row = 5;
            app.IntMethodLabel.Layout.Column = 1;

            % Create IntMethodDropDown
            app.IntMethodDropDown = uidropdown(app.IntInGrid);
            app.IntMethodDropDown.Items = {'Hình thang', 'Simpson 1/3', 'Simpson 3/8'};
            app.IntMethodDropDown.Layout.Row = 5;
            app.IntMethodDropDown.Layout.Column = 2;

            % Create IntALabel
            app.IntALabel = uilabel(app.IntInGrid);
            app.IntALabel.Text = 'Cận a';
            app.IntALabel.Layout.Row = 6;
            app.IntALabel.Layout.Column = 1;

            % Create IntAField
            app.IntAField = uieditfield(app.IntInGrid, 'numeric');
            app.IntAField.Value = 0;
            app.IntAField.Layout.Row = 6;
            app.IntAField.Layout.Column = 2;

            % Create IntBLabel
            app.IntBLabel = uilabel(app.IntInGrid);
            app.IntBLabel.Text = 'Cận b';
            app.IntBLabel.Layout.Row = 7;
            app.IntBLabel.Layout.Column = 1;

            % Create IntBField
            app.IntBField = uieditfield(app.IntInGrid, 'numeric');
            app.IntBField.Value = 1;
            app.IntBField.Layout.Row = 7;
            app.IntBField.Layout.Column = 2;

            % Create IntNLabel
            app.IntNLabel = uilabel(app.IntInGrid);
            app.IntNLabel.Text = 'Số đoạn N';
            app.IntNLabel.Layout.Row = 8;
            app.IntNLabel.Layout.Column = 1;

            % Create IntNField
            app.IntNField = uieditfield(app.IntInGrid, 'numeric');
            app.IntNField.Value = 6;
            app.IntNField.Layout.Row = 8;
            app.IntNField.Layout.Column = 2;

            % Create IntRunButton
            app.IntRunButton = uibutton(app.IntInGrid, 'push');
            app.IntRunButton.ButtonPushedFcn = createCallbackFcn(app, @IntRunButtonPushed, true);
            app.IntRunButton.Text = 'Tính toán';
            app.IntRunButton.BackgroundColor = [0.1 0.4 0.75];
            app.IntRunButton.FontColor = [1 1 1];
            app.IntRunButton.FontWeight = 'bold';
            app.IntRunButton.Layout.Row = 9;
            app.IntRunButton.Layout.Column = [1 2];

            % Create IntOutGrid
            app.IntOutGrid = uigridlayout(app.IntGrid);
            app.IntOutGrid.ColumnWidth = {'1x'};
            app.IntOutGrid.RowHeight = {22, 40, '2x', '1x'};
            app.IntOutGrid.Layout.Row = 1;
            app.IntOutGrid.Layout.Column = 2;

            % Create IntAxes
            app.IntAxes = uiaxes(app.IntOutGrid);
            app.IntAxes.XGrid = 'on';
            app.IntAxes.YGrid = 'on';
            app.IntAxes.Box = 'on';
            app.IntAxes.Layout.Row = 3;
            app.IntAxes.Layout.Column = 1;

            % Create IntResultLabel
            app.IntResultLabel = uilabel(app.IntOutGrid);
            app.IntResultLabel.Text = 'Kết quả tích phân';
            app.IntResultLabel.Layout.Row = 1;
            app.IntResultLabel.Layout.Column = 1;

            % Create IntResultField
            app.IntResultField = uieditfield(app.IntOutGrid, 'text');
            app.IntResultField.Editable = 'off';
            app.IntResultField.Layout.Row = 2;
            app.IntResultField.Layout.Column = 1;
            app.IntResultField.FontSize = 16;
            app.IntResultField.FontWeight = 'bold';

            % Create IntCompareButton
            app.IntCompareButton = uibutton(app.IntInGrid, 'push');
            app.IntCompareButton.ButtonPushedFcn = createCallbackFcn(app, @IntCompareButtonPushed, true);
            app.IntCompareButton.Text = 'So sánh tất cả';
            app.IntCompareButton.BackgroundColor = [0.88 0.91 1];
            app.IntCompareButton.FontColor = [0.06 0.17 0.37];
            app.IntCompareButton.FontWeight = 'bold';
            app.IntCompareButton.Layout.Row = 10;
            app.IntCompareButton.Layout.Column = [1 2];

            % Create IntCompareArea
            app.IntCompareArea = uitextarea(app.IntInGrid);
            app.IntCompareArea.Editable = 'off';
            app.IntCompareArea.Value = {'So sánh các phương pháp:'};
            app.IntCompareArea.Layout.Row = 11;
            app.IntCompareArea.Layout.Column = [1 2];

            % Create IntTable
            app.IntTable = uitable(app.IntOutGrid);
            app.IntTable.ColumnName = {'i'; 'x_i'; 'f(x_i)'; 'Hệ số'; 'Thành phần'};
            app.IntTable.RowName = {};
            app.IntTable.Layout.Row = 4;
            app.IntTable.Layout.Column = 1;

            % Create TeamTab
            app.TeamTab = uitab(app.TabGroup);
            app.TeamTab.Title = '6. Giới thiệu nhóm';

            % Create TeamGrid
            app.TeamGrid = uigridlayout(app.TeamTab);
            app.TeamGrid.ColumnWidth = {'1x'};
            app.TeamGrid.RowHeight = {36, 100, 24, 120, 24, '1x'};
            app.TeamGrid.Scrollable = 'on';

            % Create TeamTitle
            app.TeamTitle = uilabel(app.TeamGrid);
            app.TeamTitle.Text = 'GIỚI THIỆU ĐỒ ÁN VÀ NHÓM THỰC HIỆN';
            app.TeamTitle.FontSize = 20;
            app.TeamTitle.FontWeight = 'bold';
            app.TeamTitle.HorizontalAlignment = 'center';
            app.TeamTitle.Layout.Row = 1;
            app.TeamTitle.Layout.Column = 1;

            % Create TeamIntro
            app.TeamIntro = uitextarea(app.TeamGrid);
            app.TeamIntro.Editable = 'off';
            app.TeamIntro.FontSize = 14;
            app.TeamIntro.Value = {'Đề tài: Ứng dụng giải các bài toán Phương pháp tính trên MATLAB App Designer.'; 'Đơn vị: Khoa Điện tử - Viễn thông, Đại học Khoa học Tự nhiên.'; 'Mục tiêu: xây dựng giao diện trực quan, mỗi phương pháp được viết thành một hàm riêng.'; 'Ứng dụng cho phép tính toán, vẽ đồ thị, so sánh các phương pháp và chuyển giao diện Dark / Light.'};
            app.TeamIntro.Layout.Row = 2;
            app.TeamIntro.Layout.Column = 1;

            % Create MemberLabel
            app.MemberLabel = uilabel(app.TeamGrid);
            app.MemberLabel.Text = 'Danh sách thành viên';
            app.MemberLabel.FontSize = 15;
            app.MemberLabel.FontWeight = 'bold';
            app.MemberLabel.Layout.Row = 3;
            app.MemberLabel.Layout.Column = 1;

            % Create TeamTable
            app.TeamTable = uitable(app.TeamGrid);
            app.TeamTable.ColumnName = {'STT'; 'MSSV'; 'Họ và tên'; 'Nhiệm vụ'; 'Đóng góp (%)'};
            app.TeamTable.ColumnWidth = {60, 120, 220, '1x', 120};
            app.TeamTable.RowName = {};
            app.TeamTable.Data = {'1', '24207104', 'Huỳnh Đức Thắng', '', ''; '2', '24207045', 'Lương Chính Tông', '', ''; '3', '24207030', 'Đoàn Minh Nhật', '', ''};
            app.TeamTable.Layout.Row = 4;
            app.TeamTable.Layout.Column = 1;

            % Create FeatureLabel
            app.FeatureLabel = uilabel(app.TeamGrid);
            app.FeatureLabel.Text = 'Chức năng của ứng dụng';
            app.FeatureLabel.FontSize = 15;
            app.FeatureLabel.FontWeight = 'bold';
            app.FeatureLabel.Layout.Row = 5;
            app.FeatureLabel.Layout.Column = 1;

            % Create FeatureTable
            app.FeatureTable = uitable(app.TeamGrid);
            app.FeatureTable.ColumnName = {'Chủ đề'; 'Phương pháp và chức năng'};
            app.FeatureTable.ColumnWidth = {200, '1x'};
            app.FeatureTable.RowName = {};
            app.FeatureTable.Data = {'1. Tìm nghiệm', 'Chia đôi, Lặp, Newton (tiếp tuyến); vẽ đồ thị f(x)'; '2. Nội suy', 'Newton, Lagrange; dự đoán giá trị'; '3. Hồi quy', 'Tuyến tính, hàm mũ, mũ e, Logarit'; '4. Đạo hàm', 'Xấp xỉ tiến, lùi, trung tâm; từ dữ liệu hoặc hàm số'; '5. Tích phân', 'Hình thang, Simpson 1/3, Simpson 3/8'};
            app.FeatureTable.Layout.Row = 6;
            app.FeatureTable.Layout.Column = 1;

            app.UIFigure.Visible = 'on';
        end
    end

    methods (Access = public)

        function app = DoAnPPT
            createComponents(app)
            registerApp(app, app.UIFigure)
            runStartupFcn(app, @startupFcn)
            if nargout == 0
                clear app
            end
        end

        function delete(app)
            delete(app.UIFigure)
        end
    end
end
