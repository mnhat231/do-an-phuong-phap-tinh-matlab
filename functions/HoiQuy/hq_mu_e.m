function [g, s] = hq_mu_e(x, y)
    if any(y <= 0), error('Mũ e cần y > 0.'); end
    c = [ones(numel(x),1) x(:)] \ log(y(:));
    a = exp(c(1)); g = @(t) a*exp(c(2)*t);
    s = sprintf('y = %.6g*e^(%.6g*x)', a, c(2));
end
