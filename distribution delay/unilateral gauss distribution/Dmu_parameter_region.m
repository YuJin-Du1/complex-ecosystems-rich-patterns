% 1/Φ(mu)和D(mu)
mu_vec = linspace(0.01, 7, 300);
D_crit = zeros(size(mu_vec));

% 自定义复数误差函数
erf_z = @(z) arrayfun(@(zi) my_erf(zi), z);
Phi = @(z) 0.5 * (1 + erf_z(z / sqrt(2)));

for i = 1:length(mu_vec)
    mu = mu_vec(i);
    D_imag = @(omega) imag( (1i*omega + 1) ./ ...
        (exp(-1i*omega*mu - omega.^2/2) .* Phi(mu - 1i*omega)) );
    
    omega_scan = linspace(0.001, 10, 500);
    im_vals = arrayfun(D_imag, omega_scan);
    sign_changes = find(diff(sign(im_vals)) ~= 0, 1);
    if isempty(sign_changes)
        D_crit(i) = NaN;
        continue;
    end
    omega_low = omega_scan(sign_changes);
    omega_high = omega_scan(sign_changes + 1);
    try
        omega_star = fzero(D_imag, [omega_low, omega_high]);
        D_val = (1i*omega_star + 1) / ...
                (exp(-1i*omega_star*mu - omega_star^2/2) * Phi(mu - 1i*omega_star));
        D_crit(i) = real(D_val);
    catch
        D_crit(i) = NaN;
    end
end

mu2 = linspace(0, 7, 1000);
Phi2 = 0.5 * (1 + erf(mu2 / sqrt(2)));
inv_Phi = 1 ./ Phi2;

figure('Color','w');
plot(mu_vec, D_crit, 'b-', 'LineWidth', 1.5);   
hold on;
plot(mu2, inv_Phi, 'b-', 'LineWidth', 1.5);    
hold off;
xlim([-1, 7]);
ylim([-7, 3]);
xlabel('mu');
ylabel('D');
title('1/Φ(mu)与D(mu) ');
grid on;

% 定义 erf(z) 函数（复数）
function y = my_erf(z)
    y = zeros(size(z));
    for k = 1:numel(z)
        zi = z(k);
        if real(zi) < 0
            y(k) = -my_erf(-zi);
            continue;
        end
        if abs(zi) <= 6
            term = zi;
            s = term;
            n = 0;
            while abs(term) > eps('double') * abs(s)
                n = n + 1;
                term = -term * (zi^2) * (2*n - 1) / (n * (2*n + 1));
                s = s + term;
            end
            y(k) = (2/sqrt(pi)) * s;
        else
            y(k) = 1 - exp(-zi^2) / (zi*sqrt(pi)) * ...
                   (1 - 1/(2*zi^2) + 3/(4*zi^4) - 15/(8*zi^6) + 105/(16*zi^8));
        end
    end
end

