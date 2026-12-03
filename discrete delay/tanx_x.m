%函数tanx，x，x/(1+x^2)对比，确定x0的范围
clear; clc; close all;

% 定义 x 范围
x_start = -2*pi;
x_end = 2*pi;

% 使用 fplot 绘制 tan(x)，自动处理间断点
fplot(@(x) tan(x), [x_start, x_end], 'b-', 'LineWidth', 1.5);
hold on;

% 绘制 y = x
fplot(@(x) x, [x_start, x_end], 'r-', 'LineWidth', 1.5);

% 绘制 y = x/(1+x^2)
fplot(@(x) x./(1+x.^2), [x_start, x_end], 'g-', 'LineWidth', 1.5);

% 图形装饰
xlabel('x');
ylabel('y');
title('tan(x), x, x/(1+x^2)');
legend('tan(x)', 'x', 'x/(1+x^2)', 'Location', 'best');
grid on;

% 设置 y 轴范围
ylim([-5, 5]);

% 可选：设置 x 轴刻度
xticks(-2*pi:pi/2:2*pi);
xticklabels({'-2\pi','-3\pi/2','-\pi','-\pi/2','0','\pi/2','\pi','3\pi/2','2\pi'});