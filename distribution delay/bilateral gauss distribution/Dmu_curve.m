% 参数设置
omega = linspace(0.01, 10, 2000); 

% 计算 μ 和 D*
% 由 tan(ωμ) = -ω  且 ωμ ∈ (π/2, π) 
mu = (pi - atan(omega)) ./ omega;

% 对应的临界 D（实数）
D_star = -exp(omega.^2 / 2) .* sqrt(1 + omega.^2);

% 绘图
figure('Color', 'w');
plot(mu, D_star, 'b-', 'LineWidth', 1.5);
xlabel('mu');
ylabel('D');
title(' D(mu)');
grid on;

xline(0, 'k--', 'LineWidth', 1)
yline(1, 'k--', 'LineWidth', 1);
yline(-1, 'k--', 'LineWidth', 1);

xlim([0,10]);
ylim([-10,2]);
