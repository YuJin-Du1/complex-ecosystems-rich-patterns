% 函数曲线绘制：f(ω) = ω^2*(1+μ*D*cos(ωμ)) + ω*D*(1+μ)*sin(ωμ)
% D 为实数，μ ≥ 0

D = -0.19;         
mu = 1.5;         

% 定义 omega 的范围和步长
omega = -100 : 0.001 : 100;   

% 计算函数值
f = omega.^2 .* (1 + mu * D * cos(mu * omega)) + omega * D * (1 + mu) .* sin(mu * omega);

% 绘制曲线
figure;
plot(omega, f, 'b-', 'LineWidth', 1.5);
xlabel('\omega');
ylabel('f(\omega)');
title(['f(\omega) 曲线： D = ', num2str(D), ', \mu = ', num2str(mu)]);
grid on;
hold on;

% 添加零点标记
% 定义函数句柄，用于 fzero
func = @(w) w^2*(1 + mu*D*cos(mu*w)) + w*D*(1+mu)*sin(mu*w);

% 扫描区间，找出符号变化的点
idx = find(f(1:end-1) .* f(2:end) <= 0);   % 符号变化或过零点

roots = [];   % 存储所有零点
for i = 1:length(idx)
    w1 = omega(idx(i));
    w2 = omega(idx(i)+1);
    f1 = f(idx(i));
    f2 = f(idx(i)+1);
    if abs(f1) < 1e-12
        root = w1;
    elseif abs(f2) < 1e-12
        root = w2;
    else
        % 使用 fzero 精确求根
        try
            root = fzero(func, [w1, w2]);
        catch
            continue;   % 若区间内无根，跳过
        end
    end
    roots = [roots, root];
end

% 去重
roots = uniquetol(roots, 1e-8);

% 绘制零点
plot(roots, zeros(size(roots)), 'ro', 'MarkerSize', 6, 'MarkerFaceColor', 'r');
% 可选：添加文本标注，显示零点数值（若零点过多可省略）
% for i = 1:length(roots)
%     text(roots(i), 0, sprintf('%.2f', roots(i)), 'VerticalAlignment', 'bottom');
% end

hold off;
