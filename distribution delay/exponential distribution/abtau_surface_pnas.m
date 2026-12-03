clear

tau_max = 7;                     
b_min = -5;  b_max = 5;          
nTau = 500;  nB = 500;           % 网格密度

tau = linspace(0, tau_max, nTau);
b   = linspace(b_min, b_max, nB);
[Tau, B] = meshgrid(tau, b);     

A = 1 - (B.^2 .* Tau) ./ ((Tau + 1).^2);

% 绘制曲面
figure;
surf(A, B, Tau, 'EdgeColor', 'none', 'FaceAlpha', 0.9);
colormap(parula);                % 按 τ 着色
colorbar;
xlabel('a');  ylabel('b');  zlabel('\tau');
title('三维曲面 (a, b, \tau)');
view(135, 30);
grid on;
camlight; lighting gouraud;      % 光照增强立体感

hold on;
% 直线 a=1, b=0, τ≥0
plot3(ones(size(tau)), zeros(size(tau)), tau, 'r-', 'LineWidth', 1.5);
% 边界线 a=1, τ=0
plot3(ones(size(b)), b, zeros(size(b)), 'r-', 'LineWidth', 1.5);

% τ=1 
b_line = linspace(b_min, b_max, 500);
a_line = 1 - b_line.^2 / 4;          
tau_line = ones(size(b_line));
plot3(a_line, b_line, tau_line, 'm-', 'LineWidth', 1.5);
hold off;

