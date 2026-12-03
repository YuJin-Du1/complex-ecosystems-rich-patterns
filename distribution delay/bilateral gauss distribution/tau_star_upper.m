% τ*上界估计
D = 2;
mu = 2;
tau_star = compute_tau_star(D, mu);

function tau_star = compute_tau_star(D, mu, omega_range)
% 计算并绘制 -Im(A'/A)，返回 tau* = mu + max(-Im(A'/A))
% 输入：
%   D, mu      - 给定参数
%   omega_range - 搜索区间，例如 [-10, 10]（可选，默认 [-8, 8]）
% 输出：
%   tau_star   - τ* 的值

    if nargin < 3
        omega_range = [0, 10];      % 默认频率范围
    end

    % 在 omega_range 上密集采样
    omega = linspace(omega_range(1), omega_range(2), 20000);

    % 计算 A 和 A'
    exp_term = exp(1i * omega * mu + omega.^2 / 2);
    A = (1 + 1i * omega) .* exp_term - D;
    A_prime = exp_term .* (omega * (1 - mu) + 1i * (1 + mu + omega.^2));

    % 计算 g(omega) = -Im(A'/A)
    g = -imag(A_prime ./ A);

    % 寻找最大值及对应频率
    [g_max, idx] = max(g);
    omega_max = omega(idx);

    % 绘图
    figure;
    plot(omega, g, 'LineWidth', 1.5);
    hold on;
    plot(omega_max, g_max, 'ro', 'MarkerSize', 8, 'LineWidth', 2);
    xlabel('\omega', 'FontSize', 12);
    ylabel('-Im(A''/A)', 'FontSize', 12);
    title(sprintf('D = %.2f,  \\mu = %.2f', D, mu), 'FontSize', 14);
    legend('g(\omega)', sprintf('Max: \\omega = %.4f, g = %.6f', omega_max, g_max));
    grid on;
    hold off;

    % 计算 τ*
    tau_star = mu + g_max;

    % 输出结果
    fprintf('τ* <= μ + sup(-Im(A''/A)) = %.6f + %.6f = %.6f\n', mu, g_max, tau_star);
end