
clear; clc; close all;


models_abl = categorical({'Linear Regression', 'SVR (Default)', 'RF (Tuned)'});
models_abl = reordercats(models_abl, {'Linear Regression', 'SVR (Default)', 'RF (Tuned)'});

rmse_abl = [0.9151, 0.9131;
            0.9205, 0.8985;
            0.9213, 0.9071];

f1_abl   = [0.6148, 0.6191;
            0.6435, 0.6623;
            0.6237, 0.6323];

f5 = figure('Color', 'w', 'Position', [100, 100, 1050, 430]);


subplot(1, 2, 1);
b1 = bar(models_abl, rmse_abl, 'grouped');
b1(1).FaceColor = [0.70, 0.78, 0.88];
b1(2).FaceColor = [0.13, 0.40, 0.67];
ylabel('Test RMSE (kW-hr/m^2/day)', 'FontWeight', 'bold', 'FontSize', 10);
title('(a) Test RMSE: 4 Raw vs. 19 Features', 'FontWeight', 'bold', 'FontSize', 11);
ylim([0.87, 0.94]);
grid on; box off;
legend({'4 Raw Features', 'All 19 Features'}, 'Location', 'northeast');

for k = 1:2
    xtips = b1(k).XEndPoints;
    ytips = b1(k).YEndPoints;
    labels = string(compose('%.4f', b1(k).YData));
    text(xtips, ytips + 0.0015, labels, 'HorizontalAlignment', 'center', ...
         'VerticalAlignment', 'bottom', 'FontSize', 8.5, 'FontWeight', 'bold');
end


subplot(1, 2, 2);
b2 = bar(models_abl, f1_abl, 'grouped');
b2(1).FaceColor = [0.95, 0.78, 0.62];
b2(2).FaceColor = [0.85, 0.37, 0.09];
ylabel('Test Macro F1-Score', 'FontWeight', 'bold', 'FontSize', 10);
title('(b) Test Macro F1: 4 Raw vs. 19 Features', 'FontWeight', 'bold', 'FontSize', 11);
ylim([0.58, 0.69]);
grid on; box off;
legend({'4 Raw Features', 'All 19 Features'}, 'Location', 'northwest');

for k = 1:2
    xtips = b2(k).XEndPoints;
    ytips = b2(k).YEndPoints;
    labels = string(compose('%.4f', b2(k).YData));
    text(xtips, ytips + 0.002, labels, 'HorizontalAlignment', 'center', ...
         'VerticalAlignment', 'bottom', 'FontSize', 8.5, 'FontWeight', 'bold');
end

print(f5, 'fig5_ablation_matlab.png', '-dpng', '-r300');
disp('Saved: fig5_ablation_matlab.png');


models_all = categorical({'Persistence', 'Linear Reg', 'SVR (Def)', ...
                          'SVR (Tuned)', 'RF (Def)', 'RF (Tuned)'});
models_all = reordercats(models_all, {'Persistence', 'Linear Reg', 'SVR (Def)', ...
                                      'SVR (Tuned)', 'RF (Def)', 'RF (Tuned)'});

rmse_all = [1.0261, 1.0697, 1.0249;
            0.9076, 0.9201, 0.9131;
            0.9292, 0.9136, 0.8985;
            0.9110, 0.9124, 0.9016;
            0.9323, 0.8945, 0.9164;
            0.9025, 0.8864, 0.9071];

f1_all = [0.6443, 0.6191, 0.6623, 0.6535, 0.6291, 0.6323];

f6 = figure('Color', 'w', 'Position', [100, 100, 1180, 460]);


subplot(1, 2, 1);
b3 = bar(models_all, rmse_all, 'grouped');
b3(1).FaceColor = [0.65, 0.80, 0.89];
b3(2).FaceColor = [0.20, 0.63, 0.17];
b3(3).FaceColor = [0.12, 0.47, 0.71];
ylabel('RMSE (kW-hr/m^2/day)', 'FontWeight', 'bold', 'FontSize', 10);
title('(a) CV, Validation, and Test RMSE Across Models', 'FontWeight', 'bold', 'FontSize', 11);
ylim([0.84, 1.11]);
grid on; box off;
xtickangle(20);
legend({'5-Fold CV', 'Validation (2020-21)', 'Test (2022-23)'}, 'Location', 'northeast');


xtips3 = b3(3).XEndPoints;
ytips3 = b3(3).YEndPoints;
text(xtips3, ytips3 + 0.005, string(compose('%.3f', b3(3).YData)), ...
     'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', ...
     'FontSize', 8, 'FontWeight', 'bold', 'Color', [0.05, 0.25, 0.45]);


subplot(1, 2, 2);
b4 = bar(models_all, f1_all, 0.55);
b4.FaceColor = 'flat';
b4.CData = [0.55, 0.55, 0.55;   
            0.40, 0.60, 0.80;   
            0.13, 0.55, 0.35;   
            0.35, 0.72, 0.52;   
            0.85, 0.55, 0.25;   
            0.80, 0.25, 0.15];  
ylabel('Test Macro F1-Score', 'FontWeight', 'bold', 'FontSize', 10);
title('(b) Stage 2 Yield Tier Macro F1 (Test 2022-2023)', 'FontWeight', 'bold', 'FontSize', 11);
ylim([0.58, 0.69]);
grid on; box off;
xtickangle(20);

xtips4 = b4.XEndPoints;
ytips4 = b4.YEndPoints;
text(xtips4, ytips4 + 0.0025, string(compose('%.4f', f1_all)), ...
     'HorizontalAlignment', 'center', 'VerticalAlignment', 'bottom', ...
     'FontSize', 8.5, 'FontWeight', 'bold');

print(f6, 'fig6_model_comparison_matlab.png', '-dpng', '-r300');
disp('Saved: fig6_model_comparison_matlab.png');