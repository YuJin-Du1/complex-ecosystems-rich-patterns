% 参数设置
mu = 1.4;      
D  = -4;     

% 频率范围
omega = linspace(0, 8, 10000);  

% 分母：|iω + 1 - D exp(-iωμ - ω^2/2)|
denom = abs(1i*omega + 1 - D * exp(-1i*omega*mu - omega.^2/2));

% 分子：e^{-ω^2/2}
numer = exp(-omega.^2 / 2);

% 函数 g(ω)
g = numer ./ denom;

% 寻找最大值
[max_val, idx] = max(g);
omega_max = omega(idx);

% 计算半径
R = 1 / max_val;

% 输出结果
fprintf('μ = %.4g, D = %.4g\n', mu, D);
fprintf('sup g(ω) = %.6f, 位于 ω = %.6f\n', max_val, omega_max);
fprintf('R=1/sup g(ω) = %.6f\n', R);

% 绘图
figure('Color', 'w');
plot(omega, g, 'b-', 'LineWidth', 1.5);
hold on;
plot(omega_max, max_val, 'ro', 'MarkerSize', 8, ...
    'DisplayName', sprintf('最大值 ≈ %.4f', max_val));
xlabel('\omega');
ylabel('g(\omega)');
title(sprintf('g(\\omega) (\\mu = %.2g, D = %.2g)', mu, D));
grid on;
hold off;