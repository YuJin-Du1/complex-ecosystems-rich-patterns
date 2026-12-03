% 参数设置
D     = -1;     
tau   = 100;      
mu    = 2;      
x_val = 0.01;     

% 频率范围
omega = linspace(-20, 20, 50000);

% 计算函数Re(λ)和Im(λ)
calc_lambda = @(x, om) deal( ...
    (1+tau*x)*(x+1) - tau*om.^2 ...
        - D * ((1+tau*x)*(1+mu*x) + tau*mu*om.^2) ./ ((1+mu*x)^2 + (mu*om).^2), ...
    om*(1+tau+2*tau*x) ...
        - D * om .* (tau*(1+mu*x) - mu*(1+tau*x)) ./ ((1+mu*x)^2 + (mu*om).^2) );

% 计算 x=0 和 x=x_val 的曲线
[a0, b0] = calc_lambda(0, omega);
[ax, bx] = calc_lambda(x_val, omega);

% λ 参数曲线 (a-b 平面)
figure('Color','w');
plot(a0, b0, 'b-', 'LineWidth', 1.5); hold on;
plot(ax, bx, 'r-', 'LineWidth', 1.5);
hold off; grid on; axis equal;
xlabel('Re(\lambda) = a'); ylabel('Im(\lambda) = b');
title(sprintf('\\lambda   (\\tau=%.2g, \\mu=%.2g, D=%.2g)', tau, mu, D));

% 图2：a(ω) 和 b(ω)
figure('Color','w');

% 实部 a(ω)
subplot(2,1,1);
plot(omega, a0, 'b-', 'LineWidth', 1.5); hold on;
grid on;
xlabel('\omega'); ylabel('a(\omega) = Re(\lambda)');
title(sprintf(' a(\\omega)  (\\tau=%.2g, \\mu=%.2g, D=%.2g)', tau, mu, D));

% 虚部 b(ω)
subplot(2,1,2);
plot(omega, b0, 'b-', 'LineWidth', 1.5); hold on;
grid on;
xlabel('\omega'); ylabel('b(\omega) = Im(\lambda)');
title(sprintf(' b(\\omega)  (\\tau=%.2g, \\mu=%.2g, D=%.2g)', tau, mu, D));


%% 作图版本
D     = 2;     
tau   = 100;      
mu    = 2;      
x_val = 0.01;     

% 频率范围
omega = linspace(-4, 4, 100000);

% 计算函数Re(λ)和Im(λ)
calc_lambda = @(x, om) deal( ...
    (1+tau*x)*(x+1) - tau*om.^2 ...
        - D * ((1+tau*x)*(1+mu*x) + tau*mu*om.^2) ./ ((1+mu*x)^2 + (mu*om).^2), ...
    om*(1+tau+2*tau*x) ...
        - D * om .* (tau*(1+mu*x) - mu*(1+tau*x)) ./ ((1+mu*x)^2 + (mu*om).^2) );

% 计算 x=0 和 x=x_val 的曲线
[a0, b0] = calc_lambda(0, omega);

% 绘图
figure('Color','w');
plot(a0, b0, 'k-', 'LineWidth', 1.8);
grid on; axis equal;
xlabel('a'); ylabel('b');
% xline(1, 'k-', 'LineWidth', 2);
 xline(1-D, 'k-', 'LineWidth', 1.8);
xlim([-300,200]);
ylim([-250,250]);

% ---- 添加可移动的参数文本框（模拟图例）----
% 构造多行文本（竖直排列）
paramStr = sprintf('D = %.1f\n\\tau = %.1f\n\\mu = %.0f', D, tau, mu);

% 创建文本框，位置可自行调整 (归一化坐标 [左, 下, 宽, 高])
ann = annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...           % 支持希腊字母
    'BackgroundColor', 'white', ...     % 白底
    'EdgeColor', 'black', ...           % 黑色边框
    'LineWidth', 1, ...                 % 边框粗细
    'FitBoxToText', 'on', ...           % 自动调整大小
    'FontSize', 10, ...                 % 字体大小
    'VerticalAlignment', 'middle');     % 垂直居中



%% 作图版本（蓝色渐变，三个 tau 值，每个 tau 独立 ω 范围）
D  = 3;     
mu = 2;      

% ----- 需要绘制的 τ 值 -----
tau_vals = [10, 20, 100];   

% ----- 每个 τ 对应的 ω 范围 [min, max]（与 tau_vals 一一对应）-----
% 可按需修改，例如让 τ 大的曲线使用较小的 ω 范围，使图像更美观
omega_ranges = [-3, 3;    % τ = 10 的 ω 范围
                -3, 3;    % τ = 20 的 ω 范围
                -3, 3];   % τ = 100 的 ω 范围

% 每个 ω 向量的点数（所有 τ 共用）
n_omega = 100000;

% ---- 蓝色渐变（浅→深）----
blue_gradient = [0.55, 0.78, 0.95;   % 浅天蓝
                 0.13, 0.47, 0.78;   % 中蓝
                 0.00, 0.22, 0.8];  % 深蓝

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 τ 对应的曲线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % ---- 为当前 τ 生成独立的 ω 向量 ----
    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    
    % 当前 τ 下的特征方程函数
    calc_lambda = @(x, om) deal( ...
        (1+tau*x)*(x+1) - tau*om.^2 ...
            - D * ((1+tau*x)*(1+mu*x) + tau*mu*om.^2) ./ ((1+mu*x)^2 + (mu*om).^2), ...
        om*(1+tau+2*tau*x) ...
            - D * om .* (tau*(1+mu*x) - mu*(1+tau*x)) ./ ((1+mu*x)^2 + (mu*om).^2) );
    
    % 计算 x=0 时的实部 a 与虚部 b
    [a, b] = calc_lambda(0, omega);
    
    % 绘图
    plot(a, b, 'Color', blue_gradient(i,:), 'LineWidth', 1.5, ...
        'DisplayName', ['\tau = ' num2str(tau)]);
end

% 公共参考线
xline(1-D, 'k-', 'LineWidth', 1.8, 'DisplayName', 'a = 1-D');
grid on; axis equal;
box on;
xlabel('a'); ylabel('b');
xlim([-150, 70]);
ylim([-110, 110]);

% 图例
legend('show', 'Location', 'best');

% 参数说明文本框
paramStr = sprintf('D = %.1f\n\\mu = %.1f', D, mu);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');

%% 作图版本（固定 τ，三个指定 μ 值，蓝色渐变）
D   = 8;     
tau = 1.5;       % 固定 τ

% ----- 需要绘制的三个 μ 值（可自行修改）-----
mu_vals = [3, 5, 10, 1000];   % 不同 μ 值

% 频率范围
omega = linspace(-4, 4, 100000);

% ---- 确定的蓝色渐变（浅→深，与 mu_vals 顺序对应）----
blue_gradient = [0.55, 0.78, 0.95;   % 浅蓝
                 0.13, 0.47, 0.78;   % 中蓝 
                  0.00, 0.22, 0.8;        %深蓝
                 0.00, 0.00, 0.00];  % 黑色 

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 μ 对应的曲线
for i = 1:length(mu_vals)
    mu = mu_vals(i);
    
    % 当前 μ 下的特征方程函数
    calc_lambda = @(x, om) deal( ...
        (1+tau*x)*(x+1) - tau*om.^2 ...
            - D * ((1+tau*x)*(1+mu*x) + tau*mu*om.^2) ./ ((1+mu*x)^2 + (mu*om).^2), ...
        om*(1+tau+2*tau*x) ...
            - D * om .* (tau*(1+mu*x) - mu*(1+tau*x)) ./ ((1+mu*x)^2 + (mu*om).^2) );
    
    % 计算 x=0 时的实部 a 与虚部 b
    [a, b] = calc_lambda(0, omega);
    
    % 绘图（使用对应的蓝色，图例显示 μ 值）
    plot(a, b, 'Color', blue_gradient(i,:), 'LineWidth', 1.8, ...
        'DisplayName', ['\mu = ' num2str(mu)]);
end

% 公共参考线
 xline(1, 'k-', 'LineWidth', 1.8, 'DisplayName', 'x = 1');

grid on; axis equal;
box on;   % 显示四周边框
xlabel('a'); ylabel('b');
xlim([-10, 10]);
ylim([-10, 10]);

legend('show', 'Location', 'best');

% 参数说明文本框（显示固定的 D 和 τ）
paramStr = sprintf('D = %.1f\n\\tau = %.1f', D, tau);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');


%% 抛物线作图（沿用原格式，蓝色渐变，多 τ 叠加）
% 参数设置
tau_vals = [0.3, 1, 10];   % 需要绘制的 τ 值，可自行修改

% 自变量 b 的范围（对应原来的 omega）
b = linspace(-12, 12, 50000);   % 可根据需要调整范围或点数

% ---- 蓝色渐变（与 tau_vals 数量对应）----
% 手动指定颜色，行数需与 tau_vals 长度相同
blue_gradient = [0.2, 0.6, 0.85;   % 浅蓝
                 0, 0.447, 0.741;   % 中蓝
                 0, 0.2, 0.5];      % 深蓝

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 τ 对应的抛物线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % 计算 a = -τ/(1+τ)^2 * b^2 + 1
    a = -tau / (1 + tau)^2 * b.^2 + 1;
    
    % 绘图
    plot(a, b, 'Color', blue_gradient(i,:), 'LineWidth', 1.5, ...
        'DisplayName', ['\tau = ' num2str(tau)]);
end

% 图形修饰（沿用原格式）
xline(1, 'k-', 'LineWidth', 1.8, 'DisplayName', 'x = 1');
grid on; axis equal;   % 若觉得抛物线被压扁，可删除 axis equal
box on;
xlabel('a'); ylabel('b');
xlim([-8, 8]);   % 可自行调整
ylim([-8, 8]);

% 图例
legend('show', 'Location', 'best');

% 参数说明文本框（显示公式或固定信息）
paramStr = sprintf('a = -\\tau/(1+\\tau)^2 b^2 + 1');
annotation('textbox', [0.72, 0.75, 0.15, 0.08], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');

%% 优化abtau，多个τ值，彩色渐变

% ======================================
% Parameters
% ======================================
D  = -1;
mu = 2;

tau_vals = [10, 50, 100];

% Independent omega range for each tau
omega_ranges = [
    -3, 3;    % tau = 10
    -3, 3;    % tau = 20
    -3, 3     % tau = 100
];

n_omega = 100000;

if numel(tau_vals) ~= size(omega_ranges,1)
    error('tau_vals and omega_ranges must have the same number of rows.');
end

% Bright, distinguishable colors
curve_colors = [
    0.00, 0.55, 0.95;    % bright blue
    1.00, 0.50, 0.00;    % bright orange
    0.40, 0.75, 0.15     % bright green
];

% ======================================
% Figure and axes
% ======================================
fig = figure( ...
    'Color', 'w', ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 16, 11]);

ax = axes(fig);
hold(ax, 'on');
box(ax, 'on');
axis(ax, 'equal');

ax.FontName = 'Arial';
ax.FontSize = 10;
ax.LineWidth = 0.8;
ax.TickDir = 'out';
ax.Layer = 'top';

grid(ax, 'on');
ax.GridAlpha = 0.12;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridAlpha = 0.06;

xlim(ax, [-150, 70]);
ylim(ax, [-110, 110]);

% Reference line a = 1-D
h_ref = xline(ax, 1-D, '-', ...
    'Color', [0, 0, 0], ...
    'LineWidth', 2, ...
    'DisplayName', '$a=1-D$');

% ======================================
% Plot stability-region boundaries
% ======================================
h_curves = gobjects(numel(tau_vals),1);

for i = 1:numel(tau_vals)

    tau = tau_vals(i);
    omega = linspace( ...
        omega_ranges(i,1), ...
        omega_ranges(i,2), ...
        n_omega);

    % Lambda curve for x = 0
    calc_lambda = @(x, om) deal( ...
        (1 + tau*x)*(x + 1) - tau*om.^2 ...
        - D * ((1 + tau*x)*(1 + mu*x) + tau*mu*om.^2) ...
            ./ ((1 + mu*x)^2 + (mu*om).^2), ...
        om*(1 + tau + 2*tau*x) ...
        - D * om .* (tau*(1 + mu*x) - mu*(1 + tau*x)) ...
            ./ ((1 + mu*x)^2 + (mu*om).^2));

    [a, b] = calc_lambda(0, omega);

    h_curves(i) = plot(ax, a, b, ...
        'Color', curve_colors(i,:), ...
        'LineStyle', '-', ...
        'LineWidth', 1.7, ...
        'DisplayName', sprintf('$\\tau = %g$', tau));
end

% ======================================
% Axis labels
% ======================================
% Use ordinary Arial italic letters rather than LaTeX math glyphs
xlabel(ax, 'a', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

ylabel(ax, 'b', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

% ======================================
% Legend: tau values first, reference line last
% ======================================
lgd = legend(ax, [h_curves; h_ref], ...
    'Location', 'best', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 9, ...
    'Box', 'on', ...
    'Color', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8);

% ======================================
% Parameter box: D above mu
% ======================================
param_str = {
    sprintf('$D = %.1f$', D)
    sprintf('$\\mu = %.1f$', mu)
};

text(ax, 0.04, 0.95, param_str, ...
    'Units', 'normalized', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8, ...
    'Margin', 5, ...
    'VerticalAlignment', 'top', ...
    'HorizontalAlignment', 'left');

hold(ax, 'off');

% ======================================
% Export
% ======================================
% exportgraphics(fig, 'tau_stability_curves.pdf', ...
%     'ContentType', 'vector', ...
%     'BackgroundColor', 'white');

%% 优化后多个mu值，彩色渐变

% ======================================
% Parameters
% ======================================
D   = -4;
tau = 1.5;

mu_vals = [3, 5, 10, 1000];

% Independent omega range for each mu
omega_ranges = [
    -7, 7;     % mu = 3
    -6, 6;     % mu = 5
    -5, 5;     % mu = 10
    -4, 4      % mu = 1000
];

% Manually selected plotting range: [xmin, xmax, ymin, ymax]
axis_limits = [-8, 8, -8, 8];

n_omega = 100000;

if numel(mu_vals) ~= size(omega_ranges,1)
    error('mu_vals and omega_ranges must have the same number of rows.');
end

% Bright, distinguishable colors
curve_colors = [
    0.00, 0.55, 0.95;    % bright blue
    1.00, 0.50, 0.00;    % bright orange
    0.40, 0.75, 0.15;    % bright green
    0.65, 0.25, 0.85     % bright purple
];

% ======================================
% Figure and axes
% ======================================
fig = figure( ...
    'Color', 'w', ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 16, 11]);

ax = axes(fig);
hold(ax, 'on');
box(ax, 'on');

ax.FontName = 'Arial';
ax.FontSize = 10;
ax.LineWidth = 0.8;
ax.TickDir = 'out';
ax.Layer = 'top';

grid(ax, 'on');
ax.GridAlpha = 0.12;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridAlpha = 0.06;

% Reference line a = 1
h_ref = xline(ax, 1, '-', ...
    'Color', [0, 0, 0], ...
    'LineWidth', 2, ...
    'DisplayName', '$a=1$');

% ======================================
% Plot stability-region boundaries
% ======================================
h_curves = gobjects(numel(mu_vals),1);

for i = 1:numel(mu_vals)

    mu_val = mu_vals(i);

    omega = linspace( ...
        omega_ranges(i,1), ...
        omega_ranges(i,2), ...
        n_omega);

    % Lambda curve for x = 0
    calc_lambda = @(x, om, mu_cur) deal( ...
        (1 + tau*x)*(x + 1) - tau*om.^2 ...
        - D * ((1 + tau*x)*(1 + mu_cur*x) ...
            + tau*mu_cur*om.^2) ...
            ./ ((1 + mu_cur*x)^2 + (mu_cur*om).^2), ...
        om*(1 + tau + 2*tau*x) ...
        - D * om .* (tau*(1 + mu_cur*x) ...
            - mu_cur*(1 + tau*x)) ...
            ./ ((1 + mu_cur*x)^2 + (mu_cur*om).^2));

    [a, b] = calc_lambda(0, omega, mu_val);

    h_curves(i) = plot(ax, a, b, ...
        'Color', curve_colors(i,:), ...
        'LineStyle', '-', ...
        'LineWidth', 1.7, ...
        'DisplayName', sprintf('$\\mu = %g$', mu_val));
end

% ======================================
% Fixed axis limits
% ======================================
xlim(ax, axis_limits(1:2));
ylim(ax, axis_limits(3:4));
daspect(ax, [1, 1, 1]);

% ======================================
% Axis labels
% ======================================
xlabel(ax, 'a', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

ylabel(ax, 'b', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

% ======================================
% Legend: mu values first, reference line last
% ======================================
lgd = legend(ax, [h_curves; h_ref], ...
    'Location', 'best', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 9, ...
    'Box', 'on', ...
    'Color', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8);

% ======================================
% Parameter box: D above tau
% ======================================
param_str = {
    sprintf('$D = %.1f$', D)
    sprintf('$\\tau = %g$', tau)
};

text(ax, 0.04, 0.95, param_str, ...
    'Units', 'normalized', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8, ...
    'Margin', 5, ...
    'VerticalAlignment', 'top', ...
    'HorizontalAlignment', 'left');

hold(ax, 'off');

% ======================================
% Export
% ======================================
% exportgraphics(fig, 'mu_stability_curves.pdf', ...
%     'ContentType', 'vector', ...
%     'BackgroundColor', 'white');

%% 单个mu值

% ======================================
% Parameters
% ======================================
D       = -4;
tau     = 1.5;
mu_val  = 1000;

% Omega range
omega_range = [-7, 7];

% Manually selected plotting range: [xmin, xmax, ymin, ymax]
axis_limits = [-8, 8, -8, 8];

n_omega = 1000000;

% ======================================
% Figure and axes
% ======================================
fig = figure( ...
    'Color', 'w', ...
    'Units', 'centimeters', ...
    'Position', [2, 2, 16, 11]);

ax = axes(fig);
hold(ax, 'on');
box(ax, 'on');

ax.FontName = 'Arial';
ax.FontSize = 10;
ax.LineWidth = 0.8;
ax.TickDir = 'out';
ax.Layer = 'top';

grid(ax, 'on');
ax.GridAlpha = 0.12;
ax.XMinorGrid = 'on';
ax.YMinorGrid = 'on';
ax.MinorGridAlpha = 0.06;

% Reference line a = 1
h_ref = xline(ax, 1, '-', ...
    'Color', [0, 0, 0], ...
    'LineWidth', 2, ...
    'DisplayName', '$a=1$');

% ======================================
% Stability-region boundary
% ======================================
omega = linspace( ...
    omega_range(1), ...
    omega_range(2), ...
    n_omega);

% Lambda curve for x = 0
calc_lambda = @(x, om) deal( ...
    (1 + tau*x)*(x + 1) - tau*om.^2 ...
    - D * ((1 + tau*x)*(1 + mu_val*x) ...
        + tau*mu_val*om.^2) ...
        ./ ((1 + mu_val*x)^2 + (mu_val*om).^2), ...
    om*(1 + tau + 2*tau*x) ...
    - D * om .* (tau*(1 + mu_val*x) ...
        - mu_val*(1 + tau*x)) ...
        ./ ((1 + mu_val*x)^2 + (mu_val*om).^2));

[a, b] = calc_lambda(0, omega);

h_curve = plot(ax, a, b, ...
    'Color', [0, 0, 0], ...
    'LineStyle', '-', ...
    'LineWidth', 1.7, ...
    'DisplayName', sprintf('$\\mu = %g$', mu_val));

% ======================================
% Fixed axis limits
% ======================================
xlim(ax, axis_limits(1:2));
ylim(ax, axis_limits(3:4));
daspect(ax, [1, 1, 1]);

% ======================================
% Axis labels
% ======================================
xlabel(ax, 'a', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

ylabel(ax, 'b', ...
    'Interpreter', 'none', ...
    'FontName', 'Arial', ...
    'FontSize', 12);

% ======================================
% Legend: mu first, reference line last
% ======================================
lgd = legend(ax, [h_curve; h_ref], ...
    'Location', 'best', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 9, ...
    'Box', 'on', ...
    'Color', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8);

% ======================================
% Parameter box: D above tau
% ======================================
param_str = {
    sprintf('$D = %.1f$', D)
    sprintf('$\\tau = %g$', tau)
};

text(ax, 0.04, 0.95, param_str, ...
    'Units', 'normalized', ...
    'Interpreter', 'latex', ...
    'FontName', 'Arial', ...
    'FontSize', 10, ...
    'BackgroundColor', 'white', ...
    'EdgeColor', [0.35, 0.35, 0.35], ...
    'LineWidth', 0.8, ...
    'Margin', 5, ...
    'VerticalAlignment', 'top', ...
    'HorizontalAlignment', 'left');

hold(ax, 'off');

% ======================================
% Export
% ======================================
% exportgraphics(fig, 'single_mu_stability_curve.pdf', ...
%     'ContentType', 'vector', ...
%     'BackgroundColor', 'white');