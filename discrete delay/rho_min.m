clear
% 设置参数
D     = -0.2;      
mu    = 5;        
omega_min = 0;    
omega_max = 20;   
N_points  = 10000; 

% 定义函数 f(ω)
f = @(w) w.^2 + 2*D*(w.*sin(w*mu) - cos(w*mu));

% 密集扫描寻找全局最小值
omega_scan = linspace(omega_min, omega_max, N_points);
f_scan = f(omega_scan);
[f_min_scan, idx_min] = min(f_scan);
omega_scan_min = omega_scan(idx_min);

% 用 fminbnd 在扫描到的极小点附近进行局部精细搜索
delta = (omega_max - omega_min) / N_points * 10; % 局部搜索区间宽度
omega_local_min = max(omega_min, omega_scan_min - delta);
omega_local_max = min(omega_max, omega_scan_min + delta);
[omega_opt, f_min] = fminbnd(f, omega_local_min, omega_local_max);

% 计算 ρ = sqrt(1 + D^2 + f_min)
rho = sqrt(1 + D^2 + f_min);
% 输出结果
fprintf('全局最小值: f(%.6f) = %.6f\n', omega_opt, f_min);
fprintf('ρ = sqrt(1 + D^2 + f_min) = %.6f\n', rho);

% 绘制曲线与最小值点
omega_plot = linspace(omega_min, omega_max, 2000);
figure;
plot(omega_plot, f(omega_plot), 'b-', 'LineWidth', 1.2);
hold on;
plot(omega_opt, f_min, 'r*', 'MarkerSize', 8, 'LineWidth', 1.5);
xlabel('\omega'); ylabel('f(\omega)');
title(sprintf('D=%.2g, \\mu=%.2g, 最小值(%.4f, %.4f)', D, mu, omega_opt, f_min));
grid on;
legend('f(\omega)', '最小值');
hold off;