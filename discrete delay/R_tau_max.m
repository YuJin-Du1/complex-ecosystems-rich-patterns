function R_tau_max()
% 稳定区域的最大内切圆半径 R(tau)，并标记指定点

    tau_vec = 0.1:0.01:5; % tau 取值范围
    R_vec = zeros(size(tau_vec));

    for i = 1:length(tau_vec)
        tau = tau_vec(i);
        R_vec(i) = compute_Rmax(tau);
    end

    %  R(tau) 和 -R(tau)
    figure; hold on;
    plot(tau_vec, R_vec, 'Color', [0, 0.447, 0.741], 'LineWidth', 1.5);
    plot(tau_vec, -R_vec, 'Color', [0, 0.447, 0.741], 'LineWidth', 1.5);
    plot([0, tau_vec(end)], [1, 1], 'k-', 'LineWidth', 1.3);
    plot([0, tau_vec(end)], [-1, -1], 'k-', 'LineWidth', 1.3);

    % ===== 标记三个点（全部黑色） =====
    % 点的坐标：(D,tau) -> 图中为 (tau,D)
    % (D,tau) = (0.5,1.5)
    plot(1.5, 0.5, 'o', 'MarkerFaceColor', 'k', ...
         'MarkerEdgeColor', 'k', 'MarkerSize', 6);
    % (D,tau) = (2.5,1.5)
    plot(1.5, 2.5, 'o', 'MarkerFaceColor', 'k', ...
         'MarkerEdgeColor', 'k', 'MarkerSize', 6);
    % (D,tau) = (-2,0.2)
    plot(0.2, -2.0, 'o', 'MarkerFaceColor', 'k', ...
         'MarkerEdgeColor', 'k', 'MarkerSize', 6);

    % ===== 在点旁边添加 (a),(b),(c) 标签 =====
    text(1.5 + 0.1, 0.5 + 0, '(ii)', ...
         'FontName', 'Times New Roman', 'FontSize', 12, ...
         'Color', 'k', 'Interpreter', 'none');
    text(1.5 + 0.1, 2.5 + 0, '(iii)', ...
         'FontName', 'Times New Roman', 'FontSize', 12, ...
         'Color', 'k', 'Interpreter', 'none');
    text(0.2 + 0.1, -2.0 + 0.4, '(i)', ...
         'FontName', 'Times New Roman', 'FontSize', 12, ...
         'Color', 'k', 'Interpreter', 'none');

    xlabel('\tau', 'FontSize', 14);
    ylabel('D', 'FontSize', 14);
    grid on;

    xlim([0, 5]);
    ylim([-6, 6]);

    % ===== 添加静态标签 R(τ) 和 -R(τ) =====
    tau_end = tau_vec(end);
    R_end   = R_vec(end);

    text(0.5, 2.5, 'R(\tau)', ...
         'FontName', 'Times New Roman', 'FontSize', 12, ...
         'Interpreter', 'tex', 'Color', 'k');

    text(0.5, -2.5, '-R(\tau)', ...
         'FontName', 'Times New Roman', 'FontSize', 12, ...
         'Interpreter', 'tex', 'Color', 'k');

    hold off;
end

% ===== 以下为辅助函数 =====
function Rmax = compute_Rmax(tau)
    c_min = find_left_endpoint(tau);
    c_max = 1.0;
    opts = optimset('TolX', 1e-6, 'Display', 'off');
    [c_opt, neg_r] = fminbnd(@(c) -min_distance(c, tau), c_min, c_max, opts);
    Rmax = -neg_r;
end

function dmin = min_distance(c, tau)
    omega_end = find_omega_end(tau);
    if omega_end <= 0
        omega_end = 10 / tau;
    end
    n_grid = 50;
    omega_grid = linspace(0, omega_end, n_grid);
    dist_grid = arrayfun(@(w) distance_sq(w, c, tau), omega_grid);
    [~, idx] = min(dist_grid);
    omega_guess = omega_grid(idx);
    opts = optimset('TolX', 1e-8, 'Display', 'off');
    [omega_opt, fval] = fminbnd(@(w) distance_sq(w, c, tau), 0, omega_end, opts);
    [omega_opt2, fval2] = fminbnd(@(w) distance_sq(w, c, tau), ...
                                  max(0, omega_guess-0.5), ...
                                  min(omega_end, omega_guess+0.5), opts);
    if fval2 < fval
        fval = fval2;
    end
    dist0 = distance_sq(0, c, tau);
    dist_end = distance_sq(omega_end, c, tau);
    dmin_sq = min([fval, dist0, dist_end]);
    dmin = sqrt(dmin_sq);
end

function d2 = distance_sq(omega, c, tau)
    x = cos(omega*tau) - omega*sin(omega*tau);
    y = sin(omega*tau) + omega*cos(omega*tau);
    d2 = (x - c)^2 + y^2;
end

function omega_end = find_omega_end(tau)
    if tau <= 0
        error('tau must be positive');
    end
    a = pi/(2*tau) + 1e-6;
    b = pi/tau - 1e-6;
    if b <= a
        b = a + 0.5;
    end
    try
        omega_end = fzero(@(w) sin(w*tau) + w*cos(w*tau), [a, b]);
    catch
        omega_end = fzero(@(w) sin(w*tau) + w*cos(w*tau), a);
    end
end

function c_min = find_left_endpoint(tau)
    omega0 = find_omega_end(tau);
    c_min = cos(omega0*tau) - omega0*sin(omega0*tau);
end