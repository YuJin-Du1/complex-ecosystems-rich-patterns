% 参数设置 
mu = 2.5;      
D  = -2;   

% 频率范围
omega = linspace(0, 10, 20000);

% 自定义复数误差函数 erf_z 
erf_z = @(z) arrayfun(@(zi) my_erf(zi), z);

% 标准正态累积分布 Φ(z)
Phi = @(z) 0.5 * (1 + erf_z(z / sqrt(2)));

% 计算 f(ω) = |(iω + 1)exp(ω^2/2) - D * exp(-iωμ) * Φ(μ - iω)|
term = (1i*omega + 1).*exp(omega.^2/2) - D * exp(-1i*omega*mu) .* Phi(mu - 1i*omega);
f_omega = abs(term);

% 绘图
figure('Color', 'w');
plot(omega, f_omega, 'b-', 'LineWidth', 1.5);
xlabel('\omega');
ylabel('| i\omega + 1 - D e^{-i\omega\mu - \omega^2/2} \Phi(\mu - i\omega) |');
title(sprintf('幅值函数 (\\mu = %.2g, D = %.2g)', mu, D));
grid on;

xlim([0,10]);
ylim([0,10])

% 计算并标注最小值
[min_val, idx] = min(f_omega);
hold on;
plot(omega(idx), min_val, 'ro', 'MarkerSize', 8, 'DisplayName', ...
    sprintf('最小值 ≈ %.4f (ω = %.3f)', min_val, omega(idx)));
hold off;


% 自定义 erf 函数（复数）
function y = my_erf(z)
    y = zeros(size(z));
    for k = 1:numel(z)
        zi = z(k);
        if real(zi) < 0
            y(k) = -my_erf(-zi);
            continue;
        end
        if abs(zi) <= 6
            % 幂级数
            term = zi;
            s = term;
            n = 0;
            while abs(term) > eps * abs(s)
                n = n + 1;
                term = -term * (zi^2) * (2*n - 1) / (n * (2*n + 1));
                s = s + term;
            end
            y(k) = (2/sqrt(pi)) * s;
        else
            % 渐近展开 (Re(zi)>=0)
            y(k) = 1 - exp(-zi^2) / (zi*sqrt(pi)) * ...
                   (1 - 1/(2*zi^2) + 3/(4*zi^4) - 15/(8*zi^6) + 105/(16*zi^8));
        end
    end
end