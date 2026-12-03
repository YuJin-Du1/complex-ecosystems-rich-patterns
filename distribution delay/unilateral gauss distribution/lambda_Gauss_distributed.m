clear;
% 参数设置
tau   = 0.5;      
mu    = 0.5;      
D     = -2;      
x_val = 0.05;    

% 频率范围
omega = linspace(-20, 20, 40000);

% 自定义复数误差函数 erf_z 
erf_z = @(z) arrayfun(@(zi) my_erf(zi), z);

% 标准正态累积分布 Phi(z) = 0.5*(1 + erf(z/sqrt(2)))
Phi = @(z) 0.5 * (1 + erf_z(z / sqrt(2)));

% 拉普拉斯变换 L(z, tk) = exp(-z*tk + z^2/2) * Phi(tk - z)
L = @(z, tk) exp(-z*tk + z.^2/2) .* Phi(tk - z);

% 计算 λ 的函数： λ = (z + 1 - D * L2) / L1
calc_lambda = @(x, om) ...
    ( (x + 1i*om) + 1 - D * L(x + 1i*om, mu) ) ./ ...
    L(x + 1i*om, tau);

%  x=0 和 x=x_val 的 λ 曲线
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

xlim([-5, 5]);
ylim([-5, 5]);

% 自定义 erf(z) 函数（幂级数 + 渐近展开）
function y = my_erf(z)
    y = zeros(size(z));
    for k = 1:numel(z)
        zi = z(k);
        % 利用奇对称性处理左半平面
        if real(zi) < 0
            y(k) = -my_erf(-zi);
            continue;
        end
        % 当 |z| 较小时用幂级数，较大时用渐近展开
        if abs(zi) <= 6
            term = zi;
            sum_val = term;
            n = 0;
            while abs(term) > eps('double') * abs(sum_val)
                n = n + 1;
                term = -term * (zi^2) * (2*n - 1) / (n * (2*n + 1));
                sum_val = sum_val + term;
            end
            y(k) = (2/sqrt(pi)) * sum_val;
        else
            % 渐近展开 (适用于 Re(z)>=0, |z| 较大)
            y(k) = 1 - exp(-zi^2)/(zi*sqrt(pi)) * (1 - 1/(2*zi^2) + ...
                   3/(4*zi^4) - 15/(8*zi^6) + 105/(16*zi^8));
        end
    end
end