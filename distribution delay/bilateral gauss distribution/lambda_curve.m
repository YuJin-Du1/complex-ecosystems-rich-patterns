% 参数设置
tau   = 0.5;      
mu    = 0.5;     
D     = 0;      
x_val = 0.1;    

% 频率范围
omega = linspace(-8, 8, 40000);

% 计算 λ 的函数 
% λ = (z + 1 - D * exp(-z*mu + z^2/2)) / exp(-z*tau + z^2/2)
calc_lambda = @(x, om) ( (x + 1i*om) + 1 - D * exp(-(x+1i*om)*mu + (x+1i*om).^2/2) ) ...
                     ./ exp(-(x+1i*om)*tau + (x+1i*om).^2/2);

% x=0 和 x=x_val 
lam0 = calc_lambda(0, omega);
lamx = calc_lambda(x_val, omega);
a0 = real(lam0); b0 = imag(lam0);
ax = real(lamx); bx = imag(lamx);

% 绘图
figure('Color', 'w');
plot(a0, b0, 'b-', 'LineWidth', 1.5); hold on;
plot(ax, bx, 'r-', 'LineWidth', 1.5);
hold off; grid on; axis equal;
xlabel('a'); ylabel('b');
title(sprintf('\\lambda  (\\tau=%.2g, \\mu=%.2g, D=%.2g)', tau, mu, D));

xlim([-7,7]);
ylim([-7,7]);