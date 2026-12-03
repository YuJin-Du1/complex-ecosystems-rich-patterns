clear

% 参数设置
D = 0.5;      
mu = 2;      

% 参数网格设置 
tau_min = 0;  tau_max = 8;     
w_min  = -20;  w_max  = 20;       % ω 范围
nTau = 1000;   nW = 1000;         % 网格点数

tau = linspace(tau_min, tau_max, nTau);
w   = linspace(w_min, w_max, nW);
[Tau, W] = meshgrid(tau, w);    % Tau: nW x nTau, W: nW x nTau

% 计算 a ， b 
den = 1 + W.^2 * mu^2;         

A = 1 - Tau .* W.^2 - D * (1 + W.^2 .* Tau * mu) ./ den;
B = W .* (Tau + 1) - D * (W .* Tau - W * mu) ./ den;

% 绘制三维曲面
figure;
surf(A, B, Tau, 'EdgeColor', 'none', 'FaceAlpha', 0.9);
colormap(parula);
colorbar;                        % 颜色表示 τ 的大小
xlabel('a');  ylabel('b');  zlabel('\tau');
title(sprintf('(a,b,\\tau)   D=%.2f,  \\mu=%.2f', D, mu));
view(135, 30);
grid on;
camlight; lighting gouraud;  

xlim([-5, 5]);   
ylim([-5, 5]);   
zlim([0, 8]);   