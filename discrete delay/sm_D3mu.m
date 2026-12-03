%% ------------------------------------------------------------------------
%  Plot of  Psi(omega) = -omega^2 / (2*eta(omega))
%  with  eta(omega) = omega*sin(omega*mu) + 1 - cos(omega*mu).
%
%  The minima of Psi on the intervals where eta < 0 are exactly the critical
%  points omega*eta' = 2*eta, i.e. the values parametrized by (SM-mu3) and
%  (SM-D3-value).  The smallest of them is D_3(mu).
%
%  Only base MATLAB is used (no toolbox).
% -------------------------------------------------------------------------
clear; clc; close all;

mu   = 1;          % self-delay; try also mu = 0.5, 2, 5
wMax = 40;         % omega range [-wMax, wMax]
N    = 400001;     % number of grid points

eta = @(x) x.*sin(x*mu) + 1 - cos(x*mu);
Psi = @(x) -x.^2 ./ (2*eta(x));

w = linspace(-wMax, wMax, N);
y = Psi(w);
y(abs(eta(w)) < 1e-10) = NaN;            % Psi diverges where eta = 0

figure('Color','w'); hold on; box on; grid on;
hLine = plot(w, y, 'LineWidth', 1.1, 'Color', [0.15 0.15 0.15]);

% ---- minima of Psi on the intervals where eta < 0 -----------------------
mask = (eta(w) < 0);
imin = runmin(y, mask);                  % one minimum per maximal run
iminPos = imin(w(imin) > 0);             % the branch omega > 0
plot(w(imin), y(imin), 'o', 'MarkerSize', 6, ...
     'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k');
for k = 1:numel(iminPos)
    text(w(iminPos(k)), y(iminPos(k)), ...
         sprintf('  \\Psi_{%d}=%.3f', k, y(iminPos(k))), ...
         'VerticalAlignment', 'bottom', 'FontSize', 9);
end

fprintf('minima of Psi on {eta<0}, omega > 0, for mu = %g:\n', mu);
fprintf('  omega  :'); fprintf(' %9.4f', w(iminPos)); fprintf('\n');
fprintf('  Psi    :'); fprintf(' %9.4f', y(iminPos)); fprintf('\n');
fprintf('  strictly increasing with the interval index: %d\n', ...
        all(diff(y(iminPos)) > 0));
fprintf('  (Psi is even in omega, so the branch omega < 0 is its mirror image.)\n');

% ---- parametric value D_3(mu) ------------------------------------------
t2    = fzero(@(t) tan(t) - t, [pi, 3*pi/2 - 1e-8]);
mu3   = @(t) (t.*sin(t) - t.^2.*cos(t)) ./ (t.*sin(t) + 2*cos(t) - 2);
D3    = @(t) (t.*sin(t) + 2*cos(t) - 2).^2 ./ ...
             (2*(1 - cos(t)).*(t - sin(t)).*(t.*cos(t) - sin(t)));
tStar = fzero(@(t) mu3(t) - mu, [t2 + 1e-10, 2*pi - 1e-10]);
D3mu  = D3(tStar);

plot([-wMax, wMax], [D3mu, D3mu], 'k--', 'LineWidth', 1.1);
fprintf('parametric D_3(%g) = %.6f  (t = %.6f, omega = %.6f)\n', ...
        mu, D3mu, tStar, tStar/mu);

ymax = max(y(imin));
ylim([-0.15*ymax, 1.15*ymax]);
xlim([-wMax, wMax]);
xlabel('\omega');
ylabel('\Psi(\omega) = -\omega^2/(2\eta(\omega))');
title(sprintf('\\mu = %g: \\Psi(\\omega)', mu));
legend(hLine, '-\omega^2/(2\eta(\omega))', 'Location', 'northeast');

% ---- optional: the sign structure of eta -------------------------------
figure('Color','w'); hold on; box on; grid on;
etaNeg = eta(w);
etaNeg(etaNeg > 0) = 0;                  % keep only the part with eta < 0
area(w, etaNeg, 'FaceColor', [0.85 0.4 0.4], 'FaceAlpha', 0.35, ...
     'EdgeColor', 'none');
plot(w, eta(w), 'LineWidth', 1.1, 'Color', [0.15 0.15 0.15]);
plot([-wMax, wMax], [0 0], 'k:');
xlim([-wMax, wMax]);
xlabel('\omega'); ylabel('\eta(\omega)');
title(sprintf(['\\mu = %g: the shaded bands are the intervals ' ...
               '\\eta < 0, where \\Psi > 0'], mu));

%% ------------------------------------------------------------------------
function idx = runmin(y, mask)
%RUNMIN  One local minimum per maximal run of "mask", ignoring runs that
%        touch the boundary of the grid.
idx = [];
n = numel(y);
i = 1;
while i <= n
    if ~mask(i)
        i = i + 1;
        continue
    end
    j = i;
    while j < n && mask(j + 1)
        j = j + 1;
    end
    if i > 1 && j < n                   % drop the clipped end runs
        seg = i:j;
        [~, k] = min(y(seg));
        idx(end + 1) = seg(k);          %#ok<AGROW>
    end
    i = j + 1;
end
end