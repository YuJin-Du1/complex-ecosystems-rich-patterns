% 参数设置
D = 3;
tau = 2;        % τ ≥ 0
mu = 4;         % μ ≥ 0
ktau = 2;         % 交互时滞伽马分布的形状参数
kmu = 2;          % 自时滞伽马分布的形状参数
x = 0.01;         % 一般复点 z = x + i*omega 的实部
% ======================================
omega = linspace(-20, 20, 40000);

% 给定 x，返回 z = x + i*omega 对应的 (a,b) 曲线
calc_curve = @(x_val) deal( ...
    real((1 + tau*(x_val + 1i*omega)/ktau).^ktau .* ...
        (x_val + 1i*omega + 1 - ...
        D*(1 + mu*(x_val + 1i*omega)/kmu).^(-kmu))), ...
    imag((1 + tau*(x_val + 1i*omega)/ktau).^ktau .* ...
        (x_val + 1i*omega + 1 - ...
        D*(1 + mu*(x_val + 1i*omega)/kmu).^(-kmu))));

% 计算两条曲线
[a0, b0] = calc_curve(0);   % x = 0，即 z = i*omega
[a_x, b_x] = calc_curve(x); % 给定的 x

% 绘图
figure;
plot(a0, b0, 'b-', 'LineWidth', 1.5, 'DisplayName', 'x = 0'); hold on;
plot(a_x, b_x, 'r-', 'LineWidth', 1.5, ...
    'DisplayName', sprintf('x = %.4f', x));
legend show; grid on; axis equal;
xlabel('a'); ylabel('b');
title(sprintf('Parameter curve (D=%.1f, tau=%.1f, mu=%.1f, k\\_tau=%.1f, k\\_mu=%.1f)', ...
    D, tau, mu, ktau, kmu));



%% 不同 k 值的 lambda 参数曲线
% 参数设置
D = 0.5;
tau = 2;        % τ ≥ 0
mu = 1;         % μ ≥ 0
k_values = [0.5, 1, 1.5, 4, 8];

% 每个 k 对应的 omega 范围，与 k_values 按行一一对应
omega_ranges = [-20,    20;       % k = 0.5
                -20,    20;       % k = 1
                -2.527, 2.527;    % k = 1.5
                -1.135, 1.135;    % k = 4
                -1.055, 1.055];   % k = 8
% ======================================
n_omega = 40000;

% 检查 k_values 与 omega_ranges 是否一一对应
if length(k_values) ~= size(omega_ranges, 1)
    error('k_values 和 omega_ranges 的行数必须相同。');
end

% 绘图
figure;
hold on;
colors = lines(length(k_values));

for i = 1:length(k_values)
    k = k_values(i);

    omega = linspace(omega_ranges(i,1), ...
                     omega_ranges(i,2), n_omega);

    interaction_factor = (1 + 1i*omega*tau/k).^k;
    self_factor = (1 + 1i*omega*mu/k).^(-k);

    lambda_curve = interaction_factor .* ...
        (1 + 1i*omega - D*self_factor);

    plot(real(lambda_curve), imag(lambda_curve), ...
        'Color', colors(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', sprintf('k = %g', k));
end

legend('show', 'Location', 'best');
grid on;
axis equal;

xlabel('a');
ylabel('b');

title(sprintf( ...
    '(D=%.1f, \\tau=%.1f, \\mu=%.1f)', ...
    D, tau, mu), ...
    'Interpreter', 'tex');

xlim([-20, 5]);
ylim([-12.5, 12.5]);

%% (k_tau, k_mu)

% ======================================
% 参数设置
% ======================================
D   = 3;
tau = 2;
mu  = 4;

% 每一行是一组 (k_tau, k_mu)
k_pairs = [
    0.5, 0.5;
    1.0, 1.0;
    1.5, 2.0;
    4.0, 1.5;
    8.0, 0.5
];

% 每一行对应一组 (k_tau, k_mu) 的 omega 范围
omega_ranges = [
    -20,  20;
    -20,  20;
    -12,  12;
     -6,   6;
     -3,   3
];

% 检查参数矩阵和 omega 范围是否一一对应
if size(k_pairs,1) ~= size(omega_ranges,1)
    error('k_pairs 和 omega_ranges 的行数必须相同。');
end

n_omega = 40000;

% 坐标显示范围，可根据曲线自行调整
axis_limits = [-20, 5, -12.5, 12.5];

% ======================================
% 计算并绘图
% ======================================
figure('Color','w');
hold on;

colors = lines(size(k_pairs,1));

for i = 1:size(k_pairs,1)

    ktau = k_pairs(i,1);
    kmu  = k_pairs(i,2);

    omega = linspace(omega_ranges(i,1), ...
                     omega_ranges(i,2), ...
                     n_omega);

    % z = i*omega 时的稳定区域边界
    interaction_factor = ...
        (1 + 1i*omega*tau/ktau).^ktau;

    self_factor = ...
        (1 + 1i*omega*mu/kmu).^(-kmu);

    lambda_curve = interaction_factor .* ...
        (1 + 1i*omega - D*self_factor);

    plot(real(lambda_curve), imag(lambda_curve), ...
        'Color', colors(i,:), ...
        'LineWidth', 1.5, ...
        'DisplayName', ...
        sprintf('(k_\\tau,k_\\mu)=(%g,%g)', ktau, kmu));
end

hold off;
grid on;
axis equal;
xlim(axis_limits(1:2));
ylim(axis_limits(3:4));

xlabel('a');
ylabel('b');

title(sprintf( ...
    'Stability-region boundaries (D=%g, \\tau=%g, \\mu=%g)', ...
    D, tau, mu));

legend('show', 'Location', 'best');

%% ktau,kmu趋于无穷 与 离散

% ======================================
% Parameters
% ======================================
D   = 0.5;
tau = 1;
mu  = 1;

% First four curves: user-defined (k_tau,k_mu) pairs
k_pairs = [
    4, 0.5;
    5, 0.5;
    6, 0.5;
    7, 0.5
];

% Independent omega range for each (k_tau,k_mu) pair
omega_ranges = [
    -20, 20;
    -20, 20;
    -12, 12;
     -6,  6
];

% Separate omega range for the discrete-delay curve
discrete_omega_range = [-5, 5];

if size(k_pairs,1) ~= size(omega_ranges,1)
    error('k_pairs and omega_ranges must have the same number of rows.');
end

n_omega = 50000;

% Manually selected plotting range: [xmin, xmax, ymin, ymax]
axis_limits = [-20, 5, -12.5, 12.5];

% ======================================
% Colors
% ======================================
curve_colors = [
    0.00, 0.55, 0.95;    % blue
    1.00, 0.50, 0.00;    % orange
    0.40, 0.75, 0.15;    % green
    0.65, 0.25, 0.85     % purple
];

% ======================================
% Figure
% ======================================
figure('Color','w');
hold on;

% First four Gamma-distributed curves
for i = 1:size(k_pairs,1)

    ktau = k_pairs(i,1);
    kmu  = k_pairs(i,2);

    omega = linspace( ...
        omega_ranges(i,1), ...
        omega_ranges(i,2), ...
        n_omega);

    interaction_factor = ...
        (1 + 1i*omega*tau/ktau).^ktau;

    self_factor = ...
        (1 + 1i*omega*mu/kmu).^(-kmu);

    lambda_curve = interaction_factor .* ...
        (1 + 1i*omega - D*self_factor);

    plot(real(lambda_curve), imag(lambda_curve), ...
        'Color', curve_colors(i,:), ...
        'LineStyle', '-', ...
        'LineWidth', 1.5, ...
        'DisplayName', ...
        sprintf('(k_\\tau,k_\\mu)=(%g,%g)', ktau, kmu));
end

% ======================================
% Fifth curve: discrete-delay case
% ======================================
omega_disc = linspace( ...
    discrete_omega_range(1), ...
    discrete_omega_range(2), ...
    n_omega);

lambda_disc = ...
    (1 + 1i*omega_disc - D*exp(-1i*omega_disc*mu)) ...
    .* exp(1i*omega_disc*tau);

plot(real(lambda_disc), imag(lambda_disc), ...
    'Color', [0, 0, 0], ...
    'LineStyle', '-', ...
    'LineWidth', 1.8, ...
    'DisplayName', 'discrete case');

% ======================================
% Plot formatting
% ======================================
hold off;
grid on;
axis equal;
box on;

xlim(axis_limits(1:2));
ylim(axis_limits(3:4));

xlabel('a');
ylabel('b');

title(sprintf( ...
    ' (D=%g, \\tau=%g, \\mu=%g)', ...
    D, tau, mu));

legend( ...
    'show', ...
    'Location', 'best', ...
    'Interpreter', 'tex');

% ======================================
% Export
% ======================================
% exportgraphics(gcf, 'gamma_vs_discrete.pdf', ...
%     'ContentType', 'vector', ...
%     'BackgroundColor', 'white');