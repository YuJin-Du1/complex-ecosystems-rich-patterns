% 参数设置
D = 1.5;          
tau = 0.7;        % τ ≥ 0
mu = 200;         % μ ≥ 0
x = 0.01;          % x 值
% ======================================
omega = linspace(-20, 20, 40000);

cos_w_tau = cos(omega * tau);
sin_w_tau = sin(omega * tau);

% 定义匿名函数，给定 x 返回 (a,b) 曲线
calc_curve = @(x_val) deal( ...
    exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                       - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
    exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                       + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );

% 计算两条曲线
[a0, b0] = calc_curve(0);   % x=0 曲线
[a_x, b_x] = calc_curve(x); % 给定x值

% 绘图
figure;
plot(a0, b0, 'b-', 'LineWidth', 1.5, 'DisplayName', 'x = 0'); hold on;
plot(a_x, b_x, 'r-', 'LineWidth', 1.5, 'DisplayName', sprintf('x = %.4f', x));
legend show; grid on; axis equal;
xlabel('a'); ylabel('b');
title(sprintf('参数曲线 (D=%.4f, τ=%.4f, μ=%.4f)', D, tau, mu));

%% x=0时的 a(ω) 和 b(ω) 曲线
figure;  % 新建图形窗口
subplot(2,1,1);
plot(omega, a0, 'b-', 'LineWidth', 1.5);
xlabel('\omega');
ylabel('a');
title('a(\omega)  (x = 0)');
grid on;

subplot(2,1,2);
plot(omega, b0, 'r-', 'LineWidth', 1.5);
xlabel('\omega');
ylabel('b');
title('b(\omega)  (x = 0)');
grid on;


%% 作图代码（a,b,tau）
% 参数设置
D = -0.2;          
tau = 200;        % τ ≥ 0
mu = 5;         % μ ≥ 0
x = 0.01;          % x 值
% ======================================
omega = linspace(-10, 10, 50000);

cos_w_tau = cos(omega * tau);
sin_w_tau = sin(omega * tau);

% 定义匿名函数，给定 x 返回 (a,b) 曲线
calc_curve = @(x_val) deal( ...
    exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                       - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
    exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                       + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );

% 计算两条曲线
[a0, b0] = calc_curve(0);   % x=0 曲线

% 绘图
figure;
plot(a0, b0, 'Color', [0, 0.2, 0.5], 'LineWidth', 1.5, 'DisplayName', 'x = 0'); hold on;
grid on; axis equal;axis on;box on;
xlabel('a'); ylabel('b');

xlim([-5,5]);
ylim([-5,5]);

% ---- 添加可移动的参数文本框（模拟图例）----
% 构造多行文本（竖直排列）
paramStr = sprintf('D = %.2f\n\\tau = %.2f\n\\mu = %.2f', D, tau, mu);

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


%% 作图代码(a,b,mu)
% 参数设置
D = 0.5;          
tau = 1.5;        % τ ≥ 0
mu = 200;         % μ ≥ 0
x = 0.01;          % x 值
% ======================================
omega = linspace(-10, 10, 50000);

cos_w_tau = cos(omega * tau);
sin_w_tau = sin(omega * tau);

% 定义匿名函数，给定 x 返回 (a,b) 曲线
calc_curve = @(x_val) deal( ...
    exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                       - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
    exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                       + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );

% 计算两条曲线
[a0, b0] = calc_curve(0);   % x=0 曲线

% 绘图
figure;
plot(a0, b0, 'Color', [0.20 0.55 0.80], 'LineWidth', 1.5, 'DisplayName', 'x = 0'); hold on;
grid on; axis equal;
xlabel('a'); ylabel('b');

% 添加 D=0, x=0 曲线
D0 = 0; x0 = 0;
a_D0 = exp(x0*tau) * ( (x0+1 - D0*exp(-x0*mu).*cos(omega*mu)) .* cos_w_tau ...
                     - (omega + D0*exp(-x0*mu).*sin(omega*mu)) .* sin_w_tau );
b_D0 = exp(x0*tau) * ( (omega + D0*exp(-x0*mu).*sin(omega*mu)) .* cos_w_tau ...
                     + (x0+1 - D0*exp(-x0*mu).*cos(omega*mu)) .* sin_w_tau );
plot(a_D0, b_D0, 'Color', [0.8, 0.2, 0.2], 'LineWidth', 2, 'DisplayName', 'D=0, x=0');

xlim([-3,2]);
ylim([-2.5, 2.5]);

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



%% 作图代码（多 τ 曲线叠加，每个 τ 可独立设置 ω 范围）
% 固定参数
D   = 0.5;      
mu  = 1;         
% x   = 0.01;    % 未使用

% ----- 自行设置 τ 值 -----
tau_vals = [1, 2, 10, 100];   % 四个 τ 值

% ----- 每个 τ 对应的 ω 范围 [min, max]（与 tau_vals 一一对应）-----
% 修改这里的数值即可改变每个曲线的 ω 取值范围
omega_ranges = [-2.03, 2.03;    % τ = 1 的 ω 范围
                -1.02, 1.02;    % τ = 2
                -0.252, 0.252;    % τ = 10
                -0.031, 0.031];   % τ = 100

% 频率点数（所有曲线共用）
n_omega = 50000;

% ---- 颜色定义 ----
colors = [0.85, 0.33, 0.10;   % 橙红色
          0.00, 0.45, 0.74;   % 蓝色
          0.47, 0.67, 0.19;   % 绿色
          0.49, 0.18, 0.56];  % 紫色

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 τ 对应的曲线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % ---- 为当前 τ 生成独立的 ω 向量 ----
    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    
    % 根据当前 τ 和 ω 计算三角函数向量
    cos_w_tau = cos(omega * tau);
    sin_w_tau = sin(omega * tau);
    
    % 定义当前 τ 下的曲线计算函数
    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );
    
    % 计算 x=0 曲线
    [a0, b0] = calc_curve(0);
    
    % 绘图
    plot(a0, b0, 'Color', colors(i,:), 'LineWidth', 1.5, ...
         'DisplayName', ['\tau = ' num2str(tau)]);
end

% 图形修饰
grid on; axis equal; box on;
xlabel('a'); ylabel('b');
% 坐标轴范围可根据需要修改，或使用 auto / tight
xlim([-3, 2]);    % 可自行调整
ylim([-2.5, 2.5]);

% 图例
legend('show', 'Location', 'best');

% 参数说明文本框（只显示固定的 D 和 μ）
paramStr = sprintf('D = %.2f\n\\mu = %.2f', D, mu);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');


%% 作图代码（多 τ 曲线叠加，最后一个 τ 的 ω 采用分段区间）
% 固定参数
D   = -0.5;      
mu  = 4;         

% ----- 自行设置 τ 值 -----
tau_vals = [0.7, 1, 2, 100];   % 四个 τ 值

% ----- 前三个 τ 的 ω 范围 [min, max]（与 tau_vals 前三个一一对应）-----
omega_ranges = [-2.56, 2.56;    % τ = 1
                -2.056, 2.056;    % τ = 2
                -1.01, 1.01];   % τ = 10
% 第四个 τ 采用分段区间，见循环内

% 频率点数（前三个 τ 共用，第四个分段各占一半）
n_omega = 50000;

% ---- 颜色定义 ----
colors = [0.85, 0.33, 0.10;   % 橙红色
          0.00, 0.45, 0.74;   % 蓝色
          0.47, 0.67, 0.19;   % 绿色
          0.49, 0.18, 0.56];  % 紫色

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 τ 对应的曲线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % ---- 生成当前 τ 的 ω 向量（改动处） ----
    if i == length(tau_vals)
        % 最后一个 τ：分段区间，例如 (-1, -0.5) ∪ (0.5, 1)
        % 用 NaN 分隔两个区间，避免 plot 直接连线
        n1 = round(n_omega/2);
        n2 = n_omega - n1;
        omega1 = linspace(-0.66, -0.6, n1);
        omega2 = linspace(0.6, 0.66, n2);
        omega = [omega1, NaN, omega2];   % NaN 会断开曲线
    else
        % 前三个 τ：使用指定的连续区间
        omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    end
    
    % 计算三角函数
    cos_w_tau = cos(omega * tau);
    sin_w_tau = sin(omega * tau);
    
    % 定义曲线计算函数
    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );
    
    % 计算 x=0 曲线
    [a0, b0] = calc_curve(0);
    
    % 绘图
    plot(a0, b0, 'Color', colors(i,:), 'LineWidth', 1.5, ...
         'DisplayName', ['\tau = ' num2str(tau)]);
end

% 图形修饰
grid on; axis equal; box on;
xlabel('a'); ylabel('b');
xlim([-3.5, 2.5]);
ylim([-3, 3]);

% 图例
legend('show', 'Location', 'best');

% 参数说明文本框
paramStr = sprintf('D = %.2f\n\\mu = %.2f', D, mu);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');



%% 作图代码（多 τ 曲线叠加，每个 τ 可独立设置 ω 范围）（灰色渐变曲线）
% 固定参数
D   = 0.5;      
mu  = 5;         
% x   = 0.01;    % 未使用

% ----- 自行设置 τ 值 -----
tau_vals = [0.5, 0.8, 1.5, 100];   % 四个 τ 值

% ----- 每个 τ 对应的 ω 范围 [min, max]（与 tau_vals 一一对应）-----
% 修改这里的数值即可改变每个曲线的 ω 取值范围
omega_ranges = [-2.03, 2.03;    % τ = 1 的 ω 范围
                -1.02, 1.02;    % τ = 2
                -0.252, 0.252;    % τ = 10
                -0.031, 0.031];   % τ = 100

% 频率点数（所有曲线共用）
n_omega = 50000;

% ---- 颜色定义（灰色渐变，由浅到深，最后为黑色）----
gray_levels = [0.80, 0.55, 0.35, 0.00];   % 灰度值
colors = [gray_levels', gray_levels', gray_levels'];  % 转为 RGB

% 新建图窗
figure('Color','w');
hold on;

% 循环绘制每条 τ 对应的曲线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % ---- 为当前 τ 生成独立的 ω 向量 ----
    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    
    % 根据当前 τ 和 ω 计算三角函数向量
    cos_w_tau = cos(omega * tau);
    sin_w_tau = sin(omega * tau);
    
    % 定义当前 τ 下的曲线计算函数
    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );
    
    % 计算 x=0 曲线
    [a0, b0] = calc_curve(0);
    
    % 绘图
    plot(a0, b0, 'Color', colors(i,:), 'LineWidth', 1.5, ...
         'DisplayName', ['\tau = ' num2str(tau)]);
end

% 图形修饰
grid on; axis equal; box on;
xlabel('a'); ylabel('b');
% 坐标轴范围可根据需要修改，或使用 auto / tight
xlim([-3, 2]);    % 可自行调整
ylim([-2.5, 2.5]);

% 图例
legend('show', 'Location', 'best');

% 参数说明文本框（只显示固定的 D 和 μ）
paramStr = sprintf('D = %.2f\n\\mu = %.2f', D, mu);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');


%% 作图代码（多 τ 曲线叠加，每个 τ 可独立设置 ω 范围）（加入τ*）
% 固定参数
D   = 1.5;      
mu  = 0.5;         
% x   = 0.01;    % 未使用

% ----- 自行设置 τ 值 -----
tau_vals = [3, 3.2, 3.4, 3.45];   % 四个 τ 值

% ----- 每个 τ 对应的 ω 范围 [min, max]（与 tau_vals 一一对应）-----
% 修改这里的数值即可改变每个曲线的 ω 取值范围
omega_ranges = [-0.2262, 0.2262;    % τ = 3 的 ω 范围
                -0.165, 0.165;      % τ = 3.2
                -0.09, 0.09;        % τ = 3.4
                -0.062, 0.062];     % τ = 3.45

% 频率点数（所有曲线共用）
n_omega = 50000;

% ---- 颜色定义（灰色渐变，由浅到深，最后为黑色）----
gray_levels = [0.80, 0.55, 0.35, 0.00];   % 灰度值
colors = [gray_levels', gray_levels', gray_levels'];  % 转为 RGB

% 新建图窗
figure('Color','w');
hold on;

% 存储曲线句柄
h_curves = gobjects(1, length(tau_vals));

% 循环绘制每条 τ 对应的曲线
for i = 1:length(tau_vals)
    tau = tau_vals(i);
    
    % ---- 为当前 τ 生成独立的 ω 向量 ----
    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    
    % 根据当前 τ 和 ω 计算三角函数向量
    cos_w_tau = cos(omega * tau);
    sin_w_tau = sin(omega * tau);
    
    % 定义当前 τ 下的曲线计算函数
    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );
    
    % 计算 x=0 曲线
    [a0, b0] = calc_curve(0);
    
    % 绘图并保存句柄
    h_curves(i) = plot(a0, b0, 'Color', colors(i,:), 'LineWidth', 1.5, ...
         'DisplayName', ['\tau = ' num2str(tau)]);
end

% 计算 τ*
tau_star = (D*mu + 1) / (D - 1);

% 创建一个不可见占位对象，仅用于图例显示
% 设置 LineStyle 和 Marker 为 none，LineWidth 极小，使其图标区域几乎不可见
h_star = plot(NaN, NaN, 'LineStyle', 'none', 'Marker', 'none', ...
              'Color', 'none', 'LineWidth', 0.01, ...
              'DisplayName', sprintf('\\tau* = %.1f', tau_star));

% 图形修饰
grid on; axis equal; box on;
xlabel('a'); ylabel('b');
% 坐标轴范围可根据需要修改，或使用 auto / tight
xlim([-0.65, -0.45]);    % 可自行调整
ylim([-0.1, 0.1]);

% 图例（包含四条曲线和一个公式条目）
legend([h_curves, h_star], 'Location', 'best');

% 参数说明文本框（只显示固定的 D 和 μ）
paramStr = sprintf('D = %.2f\n\\mu = %.2f', D, mu);
annotation('textbox', [0.75, 0.75, 0.12, 0.1], ...
    'String', paramStr, ...
    'Interpreter', 'tex', ...
    'BackgroundColor', 'white', ...
    'EdgeColor', 'black', ...
    'LineWidth', 1, ...
    'FitBoxToText', 'on', ...
    'FontSize', 10, ...
    'VerticalAlignment', 'middle');





%% 优化abtau曲面
%  Boundary curves of the stability region in the (a,b) = (Re λ, Im λ) plane
%  for several interaction delays τ, with D and μ fixed.
%  Publication-style rendering (PRL single column, 8.6 cm wide).
% -------------------------------------------------------------------------
clear; 

% ---- fixed parameters ---------------------------------------------------
D  = 0.5;
mu = 1;

% ---- interaction delays and the ω range of each curve ------------------
tau_vals = [1, 2, 10, 100];
omega_ranges = [-2.03,  2.03;     % τ = 1
                -1.02,  1.02;     % τ = 2
                -0.252, 0.252;    % τ = 10
                -0.031, 0.031];   % τ = 100
n_omega = 50000;

% ---- colours (Okabe–Ito, colour-blind safe) ----------------------------
colors = [0.000, 0.447, 0.741;    % blue
          0.466, 0.674, 0.188;    % green
          0.850, 0.325, 0.098;    % vermillion
          0.494, 0.184, 0.556];   % reddish purple

% ---- figure and axes ---------------------------------------------------
fig = figure('Units','centimeters','Position',[2 2 8.6 7.6], ...
             'Color','w','PaperPositionMode','auto');
ax  = axes(fig); hold(ax,'on');

% ---- the four boundary curves ------------------------------------------
h = gobjects(numel(tau_vals),1);
for i = 1:numel(tau_vals)
    tau = tau_vals(i);

    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    cos_w_tau = cos(omega*tau);
    sin_w_tau = sin(omega*tau);

    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );

    [a0, b0] = calc_curve(0);

    h(i) = plot(ax, a0, b0, 'Color', colors(i,:), 'LineWidth', 1.3, ...
                'LineJoin', 'round');
end

% ---- reference line a = 1 - D (the τ → ∞ limit) ------------------------
plot(ax, [1-D 1-D], [-3.5 3.5], ':', 'Color', [0.45 0.45 0.45], ...
     'LineWidth', 0.9, 'HandleVisibility', 'off');
text(ax, 1-D-0.06, -3.32, '$a=1-D$', 'Interpreter', 'latex', ...
     'FontSize', 7.5, 'Color', [0.35 0.35 0.35], ...
     'HorizontalAlignment', 'right', 'VerticalAlignment', 'middle');

% ---- axis style --------------------------------------------------------
axis(ax, 'equal');
xlim(ax, [-4 3]);  ylim(ax, [-3.5 3.5]);
set(ax, 'FontSize', 9, ...
        'TickDir', 'in', 'TickLength', [0.014 0.014], ...
        'TickLabelInterpreter', 'latex', ...
        'XMinorTick', 'on', 'YMinorTick', 'on', ...
        'LineWidth', 0.75, 'Box', 'on', 'Layer', 'top', ...
        'XColor', [0.15 0.15 0.15], 'YColor', [0.15 0.15 0.15]);
grid(ax, 'off');
xlabel(ax, 'a', 'Interpreter', 'latex', 'FontSize', 10);
ylabel(ax, 'b', 'Interpreter', 'latex', 'FontSize', 10);

% ---- legend (no frame) -------------------------------------------------
labels = arrayfun(@(t) sprintf('$\\tau=%g$', t), tau_vals, 'UniformOutput', false);
lgd = legend(ax, h, labels, 'Interpreter', 'latex', 'FontSize', 8.5, ...
             'Box', 'off', 'Location', 'northeast');
lgd.ItemTokenSize = [14 7];

% ---- fixed parameters, as plain text (no box) --------------------------
text(ax, 0.03, 0.96, sprintf('$D=%.2f,\\ \\mu=%g$', D, mu), ...
     'Units', 'normalized', 'Interpreter', 'latex', 'FontSize', 10, ...
     'Color', [0.2 0.2 0.2], 'HorizontalAlignment', 'left', ...
     'VerticalAlignment', 'top');

% ---- vector output -----------------------------------------------------
% exportgraphics(fig, 'stability_regions.pdf', 'ContentType', 'vector', ...
%                'BackgroundColor', 'white');
% exportgraphics(fig, 'stability_regions.png', 'Resolution', 600);





%% ------------------------------------------------------------------------
%  Boundary curves of the discrete-delay stability region in the (a,b) plane
%  for several interaction delays τ, with D and μ fixed.
%  The last curve uses a piecewise ω range.
%  Publication-style rendering (PRL single column, 8.6 cm wide).
% -------------------------------------------------------------------------
clear; 

% ---- fixed parameters ---------------------------------------------------
D  = -0.5;
mu = 4;

% ---- interaction delays -------------------------------------------------
tau_vals = [0.7, 1, 2, 100];

% ---- ω ranges of the first three curves --------------------------------
omega_ranges = [-2.56,   2.56;
                -2.053,  2.053;
                -1.0145,   1.0145];

% ---- piecewise ω ranges of the last curve (one row per segment) ---------
omega_segments = [-0.65358, -0.6234;
                   0.6234,  0.65358];
n_omega = 50000;

% ---- colours (Okabe–Ito, colour-blind safe) ----------------------------
colors = [0.000, 0.447, 0.741;    % blue
          0.466, 0.674, 0.188;    % green
          0.850, 0.325, 0.098;    % vermillion
          0.494, 0.184, 0.556];   % reddish purple

% ---- figure and axes ---------------------------------------------------
fig = figure('Units','centimeters','Position',[2 2 8.6 7.2], ...
             'Color','w','PaperPositionMode','auto');
ax  = axes(fig); hold(ax,'on');

% ---- the four boundary curves ------------------------------------------
h = gobjects(numel(tau_vals),1);
for i = 1:numel(tau_vals)
    tau = tau_vals(i);

    % ---- ω vector of the current curve ---------------------------------
    if i == numel(tau_vals)
        % piecewise: one block per row of omega_segments, NaN in between
        omega = [];
        for k = 1:size(omega_segments,1)
            om_k  = linspace(omega_segments(k,1), omega_segments(k,2), n_omega);
            omega = [omega, om_k, NaN];      %#ok<AGROW>
        end
    else
        omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);
    end

    % ---- trigonometric factors ----------------------------------------
    cos_w_tau = cos(omega*tau);
    sin_w_tau = sin(omega*tau);

    calc_curve = @(x_val) deal( ...
        exp(x_val*tau) * ( (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* cos_w_tau ...
                           - (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* sin_w_tau ), ...
        exp(x_val*tau) * ( (omega + D*exp(-x_val*mu).*sin(omega*mu)) .* cos_w_tau ...
                           + (x_val+1 - D*exp(-x_val*mu).*cos(omega*mu)) .* sin_w_tau ) );

    [a0, b0] = calc_curve(0);

    h(i) = plot(ax, a0, b0, 'Color', colors(i,:), 'LineWidth', 1.3, ...
                'LineJoin', 'round');
end

% ---- axis style --------------------------------------------------------
xlim(ax, [-3.5 2.5]);  ylim(ax, [-3 3]);
daspect(ax, [1 1 1]);                       % equal scaling, fixed limits
set(ax, 'FontSize', 9, ...
        'TickDir', 'in', 'TickLength', [0.014 0.014], ...
        'TickLabelInterpreter', 'latex', ...
        'XMinorTick', 'on', 'YMinorTick', 'on', ...
        'LineWidth', 0.75, 'Box', 'on', 'Layer', 'top', ...
        'XColor', [0.15 0.15 0.15], 'YColor', [0.15 0.15 0.15]);
grid(ax, 'off');
xlabel(ax, 'a', 'Interpreter', 'latex', 'FontSize', 10);
ylabel(ax, 'b', 'Interpreter', 'latex', 'FontSize', 10);

% ---- legend (no frame) -------------------------------------------------
labels = arrayfun(@(t) sprintf('$\\tau=%g$', t), tau_vals, 'UniformOutput', false);
lgd = legend(ax, h, labels, 'Interpreter', 'latex', 'FontSize', 8.5, ...
             'Box', 'off', 'Location', 'northeast');
lgd.ItemTokenSize = [14 7];

% ---- fixed parameters, as plain text (no box) --------------------------
text(ax, 0.03, 0.96, sprintf('$D=%.2f,\\ \\mu=%g$', D, mu), ...
     'Units', 'normalized', 'Interpreter', 'latex', 'FontSize', 10, ...
     'Color', [0.2 0.2 0.2], 'HorizontalAlignment', 'left', ...
     'VerticalAlignment', 'top');

% ---- vector output -----------------------------------------------------
% exportgraphics(fig, 'stability_regions_piecewise.pdf', ...
%                'ContentType', 'vector', 'BackgroundColor', 'white');
% exportgraphics(fig, 'stability_regions_piecewise.png', 'Resolution', 600);

% Stability-region curves for the discrete two-delay model
% under the constraint tau + mu = alpha.

%% tau+mu=alpha
clear;

% Parameters
D = 1.5;
alpha = 3;     % tau + mu
tau = 1;         % 0 <= tau <= alpha
mu = alpha - tau;  % constraint tau + mu = alpha
x = 0.01;          % shift used to inspect the stable side

if tau < 0 || mu < 0
    error('The constraint requires 0 <= tau <= alpha.');
end

omega = linspace(-20, 20, 40000);

% Characteristic equation:
% z + 1 - lambda*exp(-z*tau) - D*exp(-z*mu) = 0
%
% For z = x + 1i*omega:
% lambda(z) = exp(z*tau)*(z + 1 - D*exp(-z*mu))
calc_curve = @(x_val) ...
    exp((x_val + 1i*omega)*tau) .* ...
    (x_val + 1i*omega + 1 - ...
    D*exp(-(x_val + 1i*omega)*mu));

lambda_0 = calc_curve(0);
lambda_x = calc_curve(x);

figure;
plot(real(lambda_0), imag(lambda_0), 'b-', ...
    'LineWidth', 1.5, 'DisplayName', 'x = 0');
hold on;
plot(real(lambda_x), imag(lambda_x), 'r-', ...
    'LineWidth', 1.5, 'DisplayName', sprintf('x = %.4f', x));

legend show; grid on; axis equal;
xlabel('a'); ylabel('b');
title(sprintf( ...
    'D=%.4f, tau=%.4f, mu=%.4f, alpha=%.4f', ...
    D, tau, mu, alpha));

%% 多个τ值，tau+mu=alpha
% Stability-region curves for the discrete two-delay model
% under the constraint tau + mu = alpha.
clear; clc; close all;

% Parameters
D = 1.5;
alpha = 3;               % tau + mu
tau_values = [0.3, 0.7, 2, 2.5];

% One omega range for each tau value
omega_ranges = [-3, 3;      
                -3, 3;      
                -3, 3;      
                -3, 3];    

n_omega = 40000;

if length(tau_values) ~= size(omega_ranges, 1)
    error('tau_values and omega_ranges must have the same number of rows.');
end

mu_values = alpha - tau_values;
if any(tau_values < 0) || any(mu_values < 0)
    error('The constraint requires 0 <= tau <= alpha for every tau.');
end

figure;
hold on;
colors = lines(length(tau_values));

for i = 1:length(tau_values)
    tau = tau_values(i);
    mu = mu_values(i);

    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);

    % For z = 1i*omega:
    % lambda(z) = exp(z*tau)*(z + 1 - D*exp(-z*mu))
    lambda_curve = exp((1i*omega)*tau) .* ...
        (1i*omega + 1 - D*exp(-(1i*omega)*mu));

    plot(real(lambda_curve), imag(lambda_curve), ...
        'Color', colors(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', sprintf('\\tau = %g, \\mu = %g', tau, mu));
end

legend show; grid on; axis equal;
xlabel('a'); ylabel('b');
title(sprintf('D = %.4f, \\alpha = %.4f', D, alpha));

%% tau+mu=alpha 

% Stability-region curves for the discrete two-delay model
% under the constraint tau + mu = alpha.
clear;

% Parameters
D = -2.5;
alpha = 6;               % tau + mu
tau_values = [1, 1.5, 3, 4.5];

% One omega range for each tau value
omega_ranges = [-4.5, 4.5;
                -4.78, 4.78;
                -0.82, 0.82;
                -5, 5];

n_omega = 40000;

if length(tau_values) ~= size(omega_ranges, 1)
    error('tau_values and omega_ranges must have the same number of rows.');
end

mu_values = alpha - tau_values;
if any(tau_values < 0) || any(mu_values < 0)
    error('The constraint requires 0 <= tau <= alpha for every tau.');
end

figure;
hold on;

% Blue, orange, purple, yellow
colors = [
    0.0000  0.4470  0.7410;
    0.8500  0.3250  0.0980;
    0.4940  0.1840  0.5560;
    0.9290  0.6940  0.1250
];

for i = 1:length(tau_values)
    tau = tau_values(i);
    mu = mu_values(i);

    omega = linspace(omega_ranges(i,1), omega_ranges(i,2), n_omega);

    % For z = 1i*omega:
    % lambda(z) = exp(z*tau)*(z + 1 - D*exp(-z*mu))
    lambda_curve = exp((1i*omega)*tau) .* ...
        (1i*omega + 1 - D*exp(-(1i*omega)*mu));

    plot(real(lambda_curve), imag(lambda_curve), ...
        'Color', colors(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', sprintf('\\tau = %g, \\mu = %g', tau, mu));
end

legend show;
grid on;
axis equal;

xlabel('a');
ylabel('b');
title(sprintf('D = %.4f, \\alpha = %.4f', D, alpha));