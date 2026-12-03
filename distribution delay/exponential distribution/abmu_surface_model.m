clear

% 参数设置
D   = 0.5;      
tau = 2;       

% 参数网格设置
mu_min = 0;  mu_max = 8;       
w_min  = -20; w_max  = 20;       
nMu = 1000;    nW  = 1000;      

mu = linspace(mu_min, mu_max, nMu);
w  = linspace(w_min,  w_max,  nW);
[Mu, W] = meshgrid(mu, w);     % Mu: nW x nMu, W: nW x nMu

% 计算 a ， b 
den = 1 + W.^2 .* Mu.^2;                       

A = 1 - tau .* W.^2 - D * (1 + W.^2 * tau .* Mu) ./ den;
B = W .* (tau + 1) - D * (W * tau - W .* Mu) ./ den;

% 绘制三维曲面 
figure;
surf(A, B, Mu, 'EdgeColor', 'none', 'FaceAlpha', 0.9);
colormap(parula);
colorbar;                                      % 颜色表示 μ 的大小
xlabel('a');  ylabel('b');  zlabel('\mu');
title(sprintf('参数曲面 (a,b,\\mu)   D=%.2f,  \\tau=%.2f', D, tau));
view(135, 30);
grid on;
camlight; lighting gouraud;

xlim([-5, 5]);   
ylim([-5, 5]);   
zlim([0, 8]);  