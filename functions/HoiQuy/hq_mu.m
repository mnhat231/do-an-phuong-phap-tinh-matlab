function [g, s] = hq_mu(x, y)
    if any(x <= 0) || any(y <= 0), error('Hàm mũ cần x > 0 và y > 0.'); end
    c = [ones(numel(x),1) log(x(:))] \ log(y(:));
    a = exp(c(1)); g = @(t) a*t.^c(2);
    s = sprintf('y = %.6g*x^(%.6g)', a, c(2));
end
