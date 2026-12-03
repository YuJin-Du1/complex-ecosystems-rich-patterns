clear; clc; close all;

% 定义 x 范围
x = linspace(0.01, 4*pi, 2000);

% 计算 h1 和 h2
h1 = x .* sin(x) - x.^2 .* cos(x);
h2 = x .* sin(x) + 2*cos(x) - 2;

% 计算比值，当 |h2| 过小时设为 NaN
tol = 1e-10;
ratio = h1 ./ h2;
ratio(abs(h2) < tol) = NaN;

% ========== 图1：h1 和 h2 ==========
figure;
plot(x, h1, 'b-', 'LineWidth', 1.5); hold on;
plot(x, h2, 'r-', 'LineWidth', 1.5);
plot(x, zeros(size(x)), 'k-', 'LineWidth', 0.5);
xlabel('x');
ylabel('y');
title('h_1(x) = x sin x - x^2 cos x,   h_2(x) = x sin x + 2 cos x - 2');
legend('h_1(x)', 'h_2(x)', 'y=0', 'Location', 'best');
grid on;
xlim([0, 4*pi]);
ylim([-100, 100]);

% ========== 图2：比值 ==========
figure;
plot(x, ratio, 'g-', 'LineWidth', 1.5); hold on;
plot(x, zeros(size(x)), 'k-', 'LineWidth', 0.5);
xlabel('x');
ylabel('r(x)');
title('r(x) = h_1(x) / h_2(x)');
legend('r(x)', 'y=0', 'Location', 'best');
grid on;
xlim([0, 2*pi]);
ylim([-5, 20]);

%% 画出参数曲线mu,D
clear; clc; close all;

% 求 x0 = tan(x)=x 在 (pi, 3pi/2) 内的根
x0 = fzero(@(x) tan(x) - x, 4.5);  % 约 4.493

% 参数 x 范围：从略大于 x0 到略小于 2π
x_start = x0 + 1e-6;
x_end   = 2*pi - 1e-6;
x_vec = linspace(x_start, x_end, 2000);

% 计算 mu(x) 和 D(x)
h1 = x_vec .* sin(x_vec) - x_vec.^2 .* cos(x_vec);
h2 = x_vec .* sin(x_vec) + 2*cos(x_vec) - 2;
mu = h1 ./ h2;   % μ(x)

% 分母中 (1+μ) sin x + x cos x
denom_D = (1+mu) .* sin(x_vec) + x_vec .* cos(x_vec);
D = -x_vec ./ (mu .* denom_D);

% 剔除数值异常点（μ>0 且 D>0）
valid = (mu > 0) & (D > 0) & isfinite(mu) & isfinite(D);
mu = mu(valid);
D = D(valid);

% 按 μ 排序
[mu, idx] = sort(mu);
D = D(idx);

% 绘图
figure;
plot(mu, D, 'b-', 'LineWidth', 1.5);
hold on;

% 使用 fplot 绘制 μD = 1 曲线（范围与 mu 相同）
fplot(@(mu) 1./mu, [min(mu), max(mu)], 'r-', 'LineWidth', 1.5);

xlabel('\mu');
ylabel('D');
title('D = D(\mu) 与 \mu D = 1');
legend('D(\mu)', '\mu D = 1', 'Location', 'best');
grid on;

xlim([0, 10]);
ylim([0, 10]);