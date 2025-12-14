function LSTM_GUI_11()
    % 📦 Model container
     model = struct('lstm', [], 'mu', [], 'sigma', [], 'selectedFeatures', [], 'testFile', '', 'data', []);

    % 🎨 Color scheme
    getColor = @(key) struct( ...
        'primary', [0.2, 0.6, 0.9], ...
        'secondary', [0.95, 0.95, 0.95], ...
        'accent', [0.2, 0.8, 0.4], ...
        'warning', [0.95, 0.6, 0.1], ...
        'error', [0.9, 0.2, 0.2], ...
        'text', [0.2, 0.2, 0.2], ...
        'lightText', [0.6, 0.6, 0.6] ...
    ).(key);

    % 🪟 Main window
    fig = uifigure('Name', '🧠 LSTM Predictor', 'Position', [300 100 800 650]);
    fig.Color = getColor('secondary');

    % Header
    header = uipanel(fig, 'Position', [0 570 800 80], 'BackgroundColor', getColor('primary'));
    uilabel(header, 'Text', '🧠 LSTM RISK PREDICTOR', 'FontSize', 24, 'FontWeight', 'bold', 'FontColor', 'white', 'Position', [20 20 400 40]);
    uilabel(header, 'Text', 'MACHINE LEARNING SYSTEM', 'FontSize', 12, 'FontColor', [1 1 1], 'Position', [25 5 200 20]);

    % Layout and panels
    contentPanel = uipanel(fig, 'Position', [20 80 760 470], 'BackgroundColor', 'white', 'BorderType', 'none');
    layout = uigridlayout(contentPanel, [4 2]);
    layout.RowHeight = {150, 100, 120, '1x'};
    layout.ColumnWidth = {'1x', '1x'};
    layout.Padding = [20 20 20 20];
    layout.RowSpacing = 15;
    layout.ColumnSpacing = 20;

    %% 📂 Load section
    loadPanel = uipanel(layout, 'Title', '📂 Load Model and File', 'FontSize', 14, 'TitlePosition', 'centertop', 'BorderType', 'line', 'HighlightColor', getColor('primary'));
    loadPanel.Layout.Row = 1;
    loadPanel.Layout.Column = 1;
    loadLayout = uigridlayout(loadPanel, [3 3]);
    loadLayout.ColumnWidth = {110, '1x', 110};
    loadLayout.RowSpacing = 15;
    loadLayout.Padding = [1 20 15 15];

    uilabel(loadLayout, 'Text', 'Model File:', 'HorizontalAlignment', 'right', 'FontSize', 12);
    lblModelStatus = uilabel(loadLayout, 'Text', 'Not Loaded', 'FontColor', getColor('error'), 'FontSize', 12);
    uibutton(loadLayout, 'Text', '📂 Load', 'FontSize', 12, 'BackgroundColor', getColor('primary'), 'FontColor', 'white', 'ButtonPushedFcn', @(btn, event) loadModelCallback());

    uilabel(loadLayout, 'Text', 'Test File:', 'HorizontalAlignment', 'right', 'FontSize', 12);
    lblFileStatus = uilabel(loadLayout, 'Text', 'Not Loaded', 'FontColor', getColor('error'), 'FontSize', 12);
    uibutton(loadLayout, 'Text', '📂 Load', 'FontSize', 12, 'BackgroundColor', getColor('primary'), 'FontColor', 'white', 'ButtonPushedFcn', @(btn, event) loadTestFileCallback());

    %% 🔮 Predict section
    predictPanel = uipanel(layout, 'Title', '🔮 Run Prediction', 'FontSize', 14, 'TitlePosition', 'centertop', 'BorderType', 'line', 'HighlightColor', getColor('primary'));
    predictPanel.Layout.Row = 1;
    predictPanel.Layout.Column = 2;
    predictLayout = uigridlayout(predictPanel, [2 1]);
    predictLayout.RowHeight = {'1x', '1x'};
    predictLayout.Padding = [15 20 15 15];

    uilabel(predictLayout, 'Text', 'Click to run prediction after loading model & test file.', 'FontSize', 12, 'FontColor', getColor('text'));
    btnPredict = uibutton(predictLayout, 'Text', '▶️ RUN PREDICTION', 'FontSize', 16, 'FontWeight', 'bold', 'BackgroundColor', getColor('accent'), 'FontColor', 'white', 'ButtonPushedFcn', @(btn, event) predictFile());

    %% 📊 Result Display
    resultGrid = uigridlayout(layout);
    resultGrid.Layout.Row = 2;
    resultGrid.Layout.Column = [1 2];
    resultGrid.ColumnWidth = {'1x', '1x'};
    resultGrid.RowHeight = {'1x'};
    resultGrid.ColumnSpacing = 30;

    lblActual = uilabel(resultGrid, 'Text', 'Waiting for result...', 'BackgroundColor', [0.9 0.9 0.9], 'FontSize', 16, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'VerticalAlignment', 'center', 'WordWrap', 'on');
    lblPredict = uilabel(resultGrid, 'Text', '', 'BackgroundColor', [0.9 0.9 0.9], 'FontSize', 16, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'VerticalAlignment', 'center', 'WordWrap', 'on');

    %% 📌 Status Bar
    statusBar = uipanel(fig, 'Position', [0 0 800 60], 'BackgroundColor', [0.97 0.97 0.97]);
    statusText = uilabel(statusBar, 'Text', '🟢 System Ready', 'FontWeight', 'bold', 'FontSize', 12, 'FontColor', getColor('accent'), 'Position', [20, 20, 600, 20]);

    %% 🧾 Risk Level Legend
    uilabel(fig, 'Text', sprintf(['1 – Very Low   : 🟩     ', ...
                                  '2 – Low        : 🟩     ', ...
                                  '3 – Medium     : 🟨     ', ...
                                  '4 – High       : 🟧     ', ...
                                  '5 – Very High  : 🟥']), ...
        'FontSize', 15, ...
        'FontWeight', 'bold', ...
        'FontColor', getColor('text'), ...
        'Position', [20 65 760 30], ...
        'HorizontalAlignment', 'center', ...
        'BackgroundColor', getColor('secondary'));
 
    %% CALLBACK FUNCTIONS
    function loadModelCallback()
        [f, p] = uigetfile('*.mat', 'Select Model File');
        if isequal(f, 0), return; end
        try
            d = load(fullfile(p, f));
  
            % 🧠 โหลด LSTM
            if isfield(d, 'final_net')
                model.lstm = d.final_net;
            else
                error('❌ ไม่พบ final_net ในไฟล์');
            end

            model.mu = d.mu;
            model.sigma = d.sigma;
    
            % ✅ ใช้ชื่อฟีเจอร์ตรงกันกับตอน train
            model.selectedFeatures = {'temperature', 'pressure', 'volt'};
    
            lblModelStatus.Text = f;
            lblModelStatus.FontColor = getColor('accent');
            updateStatus('✅ Model loaded successfully');
        catch e
            lblModelStatus.Text = 'Not Loaded';
            lblModelStatus.FontColor = getColor('error');
            updateStatus(['❌ Error loading model: ', e.message]);
        end
    end



    function loadTestFileCallback()
        [f, p] = uigetfile('*.xlsx', 'Select Test File');
        if isequal(f, 0), return; end
        try
            opts = detectImportOptions(fullfile(p, f));
            opts.SelectedVariableNames = {'temperature', 'pressure', 'volt'};
            opts = setvartype(opts, {'temperature', 'pressure', 'volt'}, 'double');  % ✅ Force numeric
    
            model.testFile = fullfile(p, f);
            model.data = readtable(model.testFile, opts);
    
            lblFileStatus.Text = f;
            lblFileStatus.FontColor = getColor('accent');
            updateStatus('✅ Test file loaded successfully');
        catch e
            lblFileStatus.Text = 'Not Loaded';
            lblFileStatus.FontColor = getColor('error');
            updateStatus(['❌ Error loading test file: ', e.message]);
        end
    end

function predictFile()
    try
        if isempty(model.lstm) || isempty(model.data)
            uialert(fig, 'Please load both model and test file.', 'Missing Data');
            return;
        end
        updateStatus('🔄 Predicting...');

        % 🔁 ดึง window 1–60 → reshape สำหรับ predict
        dataFeatures = model.data(:, model.selectedFeatures);
        windowData = table2array(dataFeatures(1:60, :));  % 60x3

        % ✅ แปลงเป็น 1x180 (flatten แล้ว normalize)
        X_flat = reshape(windowData', 1, []);      % 1x180
        X_norm = (X_flat - model.mu) ./ model.sigma;
        X_input = {X_norm'};                       % Transpose → 180x1

        % 🔮 ทำนาย
        pred_prob = predict(model.lstm, X_input);
        [~, predClass] = max(pred_prob);

        % 📌 ค่าเฉลี่ยจาก window
        avg_temp = mean(windowData(:, 1));
        avg_pres = mean(windowData(:, 2));
        avg_volt = mean(windowData(:, 3));

        % 🧮 คำนวณ level จาก avg
        temp_lvl_pred = (avg_temp < 25)*1 + (avg_temp >= 25 & avg_temp < 30)*2 + ...
                        (avg_temp >= 30 & avg_temp < 38)*3 + (avg_temp >= 38)*4;
        pressure_lvl_pred = (avg_pres < 6)*1 + (avg_pres >= 6 & avg_pres < 7.5)*2 + ...
                            (avg_pres >= 7.5 & avg_pres < 9)*3 + (avg_pres >= 9)*4;
        volt_lvl_pred = (avg_volt == 0)*1 + (avg_volt > 0 & avg_volt < 380)*2 + ...
                        (avg_volt > 380 & avg_volt < 410)*3 + (avg_volt >= 410)*4;

        score_pred = temp_lvl_pred + pressure_lvl_pred + volt_lvl_pred;
        define_risk = @(x) (x <= 5)*1 + (x > 5 & x < 8)*2 + (x == 8)*3 + (x == 9)*4 + (x >= 10)*5;
        risk_lvl_from_levels = define_risk(score_pred);

        % ✅ ค่าจริงจากแถวที่ 61
        row = model.data(61, :);
        tf = row.temperature; pf = row.pressure; vf = row.volt;
        temp_lvl = (tf < 25)*1 + (tf >= 25 & tf < 30)*2 + (tf >= 30 & tf < 38)*3 + (tf >= 38)*4;
        pressure_lvl = (pf < 6)*1 + (pf >= 6 & pf < 7.5)*2 + (pf >= 7.5 & pf < 9)*3 + (pf >= 9)*4;
        volt_lvl = (vf == 0)*1 + (vf > 0 & vf < 380)*2 + (vf > 380 & vf < 410)*3 + (vf >= 410)*4;
        score = temp_lvl + pressure_lvl + volt_lvl;
        risk_level = define_risk(score);

        % 🧾 Text – Actual
        actualText = sprintf('✅ Actual:\nLevel %d – %s', risk_level, getRiskName(risk_level));
        actualDetailText = sprintf([ ...
            'Temp_lvl     = %d\n' ...
            'Pressure_lvl = %d\n' ...
            'Volt_lvl     = %d\n' ...
            'Score        = %d\n' ...
            'Risk_lvl     = %d = %s'], ...
            temp_lvl, pressure_lvl, volt_lvl, score, risk_level, getRiskName(risk_level));

        % 🧾 Text – Predicted (แก้แล้ว)
        predText = sprintf('🔮 Predicted:\nLevel %d – %s', risk_lvl_from_levels, getRiskName(risk_lvl_from_levels));
        predDetailText = sprintf([ ...
            'Temp_lvl     = %d\n' ...
            'Pressure_lvl = %d\n' ...
            'Volt_lvl     = %d\n' ...
            'Score        = %d\n' ...
            'Risk_lvl     = %d = %s'], ...
            temp_lvl_pred, pressure_lvl_pred, volt_lvl_pred, score_pred, ...
            risk_lvl_from_levels, getRiskName(risk_lvl_from_levels));

        % 🎨 แสดงผล
        actualColor = getRiskColorHex(risk_level);
        predColor = getRiskColorHex(risk_lvl_from_levels); % <<== ใช้ risk_lvl_from_levels
        lblActual.Text = actualText;
        lblActual.BackgroundColor = hex2rgb(actualColor);
        lblActual.FontColor = [1 1 1];
        lblPredict.Text = predText;
        lblPredict.BackgroundColor = hex2rgb(predColor);
        lblPredict.FontColor = [1 1 1];

        % 🌟 รายละเอียด
        detailPanel = uipanel(layout, ...
            'Title', '📋 Risk Level Details', ...
            'FontSize', 14, ...
            'TitlePosition', 'centertop', ...
            'BackgroundColor', [0.98 0.98 0.98], ...
            'HighlightColor', getColor('primary'), ...
            'BorderType', 'line');
        detailPanel.Layout.Row = 3;
        detailPanel.Layout.Column = [1 2];

        detailLayout = uigridlayout(detailPanel, [1 2]);
        detailLayout.ColumnWidth = {'1x', '1x'};
        detailLayout.RowHeight = {'fit'};
        detailLayout.Padding = [10 10 10 10];

        uilabel(detailLayout, ...
            'Text', actualDetailText, ...
            'FontName', 'Courier New', ...
            'FontSize', 13, ...
            'HorizontalAlignment', 'left', ...
            'VerticalAlignment', 'top', ...
            'WordWrap', 'on');

        uilabel(detailLayout, ...
            'Text', predDetailText, ...
            'FontName', 'Courier New', ...
            'FontSize', 13, ...
            'HorizontalAlignment', 'left', ...
            'VerticalAlignment', 'top', ...
            'WordWrap', 'on');

        updateStatus(['✅ Prediction complete. Predicted class: ', num2str(predClass)]);
    catch e
        updateStatus(['❌ Error: ', e.message]);
    end
end



    function updateStatus(msg)
        statusText.Text = msg;
        if contains(msg, '❌')
            statusText.FontColor = getColor('error');
        elseif contains(msg, '⚠️')
            statusText.FontColor = getColor('warning');
        else
            statusText.FontColor = getColor('accent');
        end
    end

    function [trueClass, predClass] = computeLabels(row, modelSVM, featureRow)
        tf = row.temperature; pf = row.pressure; vf = row.volt;
        temp_lvl = (tf < 25)*1 + (tf >= 25 & tf < 30)*2 + (tf >= 30 & tf < 38)*3 + (tf >= 38)*4;
        pressure_lvl = (pf < 6)*1 + (pf >= 6 & pf < 7.5)*2 + (pf >= 7.5 & pf < 9)*3 + (pf >= 9)*4;
        volt_lvl = (vf == 0)*1 + (vf > 0 & vf < 380)*2 + (vf > 380 & vf < 410)*3 + (vf >= 410)*4;
        score = temp_lvl + pressure_lvl + volt_lvl;
        define_risk = @(x) (x <= 5)*1 + (x > 5 & x < 8)*2 + (x == 8)*3 + (x == 9)*4 + (x >= 10)*5;
        trueClass = define_risk(score);
        predClass = predict(modelSVM, featureRow);
    end

    function name = getRiskName(level)
        names = {'Very Low', 'Low', 'Medium', 'High', 'Very High'};
        name = names{level};
    end

    function colorHex = getRiskColorHex(level)
        colors = {'#2196F3', '#4CAF50', '#FFC107', '#FF5722', '#F44336'};
        colorHex = colors{level};
    end

    function rgb = hex2rgb(hex)
        hex = char(hex);
        if hex(1) == '#', hex = hex(2:end); end
        rgb = reshape(sscanf(hex, '%2x')/255, 1, 3);
    end
end
