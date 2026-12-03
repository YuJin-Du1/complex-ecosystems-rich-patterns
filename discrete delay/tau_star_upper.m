% 参数设置
D  = -6.5;   % 实数D>1或D<D(mu) <-1
mu = 3;   

w_roots = [];
if abs(D) >= 1
    if abs(D) > 1
        w_cand = [sqrt(D^2-1), -sqrt(D^2-1)];
    else          % D = ±1 → ω = 0
        w_cand = 0;
    end
    w_cand = unique(w_cand);
    % 验证虚部条件: ω cos(ωμ) + sin(ωμ) = 0
    for w0 = w_cand
        if abs(w0*cos(w0*mu) + sin(w0*mu)) < 1e-10
            w_roots(end+1) = w0;
        end
    end
end

w_lim = 20;                  % 默认绘图范围
if ~isempty(w_roots)
    w_lim = max(w_lim, max(abs(w_roots)) + 5);
end
N = 40000;                   % 网格点数
w = linspace(0, w_lim, N)';
w_full = unique([w; w_roots(:)]);   % 合并根并排序


% 计算函数 f(ω) = -Im(A'/A)
num = D*(1+mu)*cos(mu*w_full) - D*mu*w_full.*sin(mu*w_full) ...
      - mu*w_full.^2 - (1+mu);
den = 1 + w_full.^2 + D^2 - 2*D*cos(mu*w_full) + 2*D*w_full.*sin(mu*w_full);
f = num ./ den;      % 初始计算（在根处为 NaN 或 Inf）

% 对靠近根的点，用解析极限值替换
if ~isempty(w_roots)
    tol = 1e-12;
    for w0 = w_roots
        idx = abs(w_full - w0) < tol;
        % 极限值：f(w0) = - (μ/2)[ 1 + (1+μ)/((1+μ)² + (μ w0)²) ]
        f_lim = - (mu/2) * (1 + (1+mu) / ((1+mu)^2 + (mu*w0)^2));
        f(idx) = f_lim;
    end
end

% 绘图与输出最大值

figure;
plot(w_full, f, 'b-', 'LineWidth', 1.5);
xlabel('\omega'); ylabel('f(\omega) = -Im(A''/A)');
title(sprintf('D = %.2f, \\mu = %.2f', D, mu));
grid on;

[f_max, idx_max] = max(f);
w_max = w_full(idx_max);
fprintf('全局最大值: f(%.6f) = %.6f\n', w_max, f_max);
fprintf('τ* ≤ μ + max f = %.6f\n', mu + f_max);

hold on;
plot(w_max, f_max, 'ro', 'MarkerSize', 8, 'LineWidth', 1.5);
hold off;