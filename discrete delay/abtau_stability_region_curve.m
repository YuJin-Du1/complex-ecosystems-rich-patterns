clear
% 曲线1：临界曲线
t_start = fzero(@(t) tan(t) - t/(t^2+1), pi+0.1);
t_end   = fzero(@(t) tan(t) - t, 4.5);
t_vec   = linspace(t_start+1e-6, t_end-1e-6, 4000);

tan_t = tan(t_vec);
mu1   = (t_vec.^2 .* tan_t) ./ (t_vec - tan_t) - 1;
muD1  = (sin(t_vec) - t_vec.*cos(t_vec)) ./ (t_vec - sin(t_vec).*cos(t_vec));
D1    = muD1 ./ mu1;

% 曲线2：参数曲线
x0    = fzero(@(x) tan(x) - x, 4.5);
x_vec = linspace(x0+1e-6, 2*pi-1e-6, 4000);

h1 = x_vec.*sin(x_vec) - x_vec.^2.*cos(x_vec);
h2 = x_vec.*sin(x_vec) + 2*cos(x_vec) - 2;
mu2 = h1 ./ h2;

denom_D2 = (1+mu2).*sin(x_vec) + x_vec.*cos(x_vec);
D2 = -x_vec ./ (mu2 .* denom_D2);

valid = (mu2 > 0) & (D2 > 0) & isfinite(mu2) & isfinite(D2);
mu2 = mu2(valid);  D2 = D2(valid);
[mu2, idx] = sort(mu2);  D2 = D2(idx);

% 曲线3：参数曲线a(tau)
y = linspace(pi/2 + 1e-4, pi - 1e-4, 10000);  % 避开端点奇异
tau = -y .* cot(y);
D3   = 1 ./ cos(y);

% μD = 1 和 D = -1/(μ(2+μ))
mu_aux  = linspace(0.001, 50, 20000);
D_new   = -1 ./ (mu_aux .* (2 + mu_aux));
% D_n   = -1 ./ (mu_aux);

% 统一绘图
figure; hold on;
plot(mu1, D1, 'Color', [0, 0.447, 0.741], 'LineWidth', 1.5);
plot(mu2, D2, 'Color',[0.2, 0.6, 0.85], 'LineWidth', 1.5);
plot(tau, D3, 'k-', 'LineWidth', 1.5);
plot(mu_aux, D_new, 'Color', [0, 0.2, 0.5], 'LineWidth', 1.5);
% plot(mu_aux, D_n , 'y', 'LineWidth', 1.5);

% 标记水平线 D = 0 和 D = 1,tau=0
xline(0, 'k-', 'LineWidth', 1)
yline(0, 'k--', 'LineWidth', 1);
yline(1, 'k-', 'LineWidth', 1.5);
yline(-1, 'k-', 'LineWidth', 1);

xlabel('\mu'); ylabel('D');

grid on;
xlim([0, 10]);
ylim([-5, 5]);

%% ______________________________________________________________
% 作图版本
clear
% 曲线1：临界曲线
t_start = fzero(@(t) tan(t) - t/(t^2+1), pi+0.1);
t_end   = fzero(@(t) tan(t) - t, 4.5);
t_vec   = linspace(t_start+1e-6, t_end-1e-6, 4000);

tan_t = tan(t_vec);
mu1   = (t_vec.^2 .* tan_t) ./ (t_vec - tan_t) - 1;
muD1  = (sin(t_vec) - t_vec.*cos(t_vec)) ./ (t_vec - sin(t_vec).*cos(t_vec));
D1    = muD1 ./ mu1;

% 曲线2：参数曲线
x0    = fzero(@(x) tan(x) - x, 4.5);
x_vec = linspace(x0+1e-6, 2*pi-1e-6, 4000);

h1 = x_vec.*sin(x_vec) - x_vec.^2.*cos(x_vec);
h2 = x_vec.*sin(x_vec) + 2*cos(x_vec) - 2;
mu2 = h1 ./ h2;

denom_D2 = (1+mu2).*sin(x_vec) + x_vec.*cos(x_vec);
D2 = -x_vec ./ (mu2 .* denom_D2);

valid = (mu2 > 0) & (D2 > 0) & isfinite(mu2) & isfinite(D2);
mu2 = mu2(valid);  D2 = D2(valid);
[mu2, idx] = sort(mu2);  D2 = D2(idx);

% 曲线3：参数曲线a(tau)
y = linspace(pi/2 + 1e-4, pi - 1e-4, 10000);  % 避开端点奇异
tau = -y .* cot(y);
D3   = 1 ./ cos(y);

% μD = 1 和 D = -1/(μ(2+μ))
mu_aux  = linspace(0.001, 50, 20000);
D_new   = -1 ./ (mu_aux .* (2 + mu_aux));

% 统一绘图
figure; hold on;
plot(mu1, D1, 'Color', [0, 0.447, 0.741], 'LineWidth', 1.5);
plot(mu2, D2, 'Color',[0.2, 0.6, 0.85], 'LineWidth', 1.5);
plot(tau, D3, 'k-', 'LineWidth', 1.5);
plot(mu_aux, D_new, 'Color', [0, 0.2, 0.5], 'LineWidth', 1.5);

% 标记水平线 D = 0 和 D = 1,tau=0
xline(0, 'k-', 'LineWidth', 1)
yline(0, 'k--', 'LineWidth', 1);
yline(1, 'k-', 'LineWidth', 1.5);
yline(-1, 'k-', 'LineWidth', 1);

% ===== 标记六个指定点 (D, mu) -> 图中坐标 (mu, D) =====
% 点列表: (mu, D) 对应关系
%points = [1.0, 0.5;   % (D,mu) = (0.5, 1)  -> (mu=1, D=0.5)
 %         5.0, 0.5;   % (D,mu) = (0.5, 5)  -> (mu=5, D=0.5)
  %        4.0, -0.5;  % (D,mu) = (-0.5, 4) -> (mu=4, D=-0.5)
   %       0.5, 1.5;   % (D,mu) = (1.5, 0.5)-> (mu=0.5, D=1.5)
    %      1.0, 2.0;   % (D,mu) = (2, 1)    -> (mu=1, D=2)
     %     4.0, 3.0];  % (D,mu) = (3, 4)    -> (mu=4, D=3)

% 绘制黑色实心圆点，大小为6，黑色边缘
%for i = 1:size(points,1)
 %   plot(points(i,1), points(i,2), 'o', ...
  %      'MarkerFaceColor', 'k', ...
   %     'MarkerEdgeColor', 'k', ...
    %    'MarkerSize', 6);
%end

% 在每个点旁边添加 (a) 到 (f) 标签
%labels_points = {'(a)', '(b)', '(c)', '(d)', '(e)', '(f)'};
%offset = [0.2, 0.2];  % 标签偏移量
%for i = 1:size(points,1)
 %   text(points(i,1)+offset(1), points(i,2)+offset(2), labels_points{i}, ...
  %      'FontName', 'Times New Roman', 'FontSize', 12, ...
   %     'Color', 'k', 'Interpreter', 'none');
%end

xlabel('\mu'); ylabel('D');

grid on;
xlim([0, 10]);
ylim([-5, 5]);

% ===== 添加可拖动曲线标签（Times New Roman，μ为希腊字体） =====
% 标签文本与初始位置（第四个标签为 D_new 曲线）
labels = {'D_1(\mu)', 'D_3(\mu)', 'D_2(\mu)', '-1/[\mu(2+\mu)]'};
initPos = [2.0, 2.5; ...   % D_1
           6.0, 1.8; ...   % D_3
           0.5, -3.0; ...  % D_2
           2.5, -0.8];     % D_new 标签

% 创建标签并设定字体
hTxt = gobjects(1,4);
for i = 1:4
    hTxt(i) = text(initPos(i,1), initPos(i,2), labels{i}, ...
        'FontName', 'Times New Roman', 'FontSize', 12, ...
        'Interpreter', 'tex', 'ButtonDownFcn', @startDrag);
end

% ===== 拖动功能（极简，仅几十行） =====
function startDrag(src, ~)
    fig = ancestor(src, 'figure');
    % 记录初始鼠标位置与标签位置的差值
    cp = fig.CurrentPoint;
    offset = cp(1,1:2) - [src.Position(1), src.Position(2)];
    % 设置窗口级回调
    set(fig, 'WindowButtonMotionFcn', @(fig,~) dragMotion(fig, src, offset), ...
             'WindowButtonUpFcn',     @stopDrag);
end

function dragMotion(fig, src, offset)
    cp = fig.CurrentPoint;
    src.Position = [cp(1,1:2) - offset, 0];
end

function stopDrag(fig, ~)
    set(fig, 'WindowButtonMotionFcn', '', 'WindowButtonUpFcn', '');
end