function [g, s] = hq_logarit(x, y)
    if any(x <= 0), error('Logarit cần x > 0.'); end
    c = [ones(numel(x),1) log(x(:))] \ y(:);
    g = @(t) c(1) + c(2)*log(t);
    s = sprintf('y = %.6g + (%.6g)*ln(x)', c(1), c(2));
end
