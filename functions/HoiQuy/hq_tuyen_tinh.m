function [g, s] = hq_tuyen_tinh(x, y)
    c = [ones(numel(x),1) x(:)] \ y(:);
    g = @(t) c(1) + c(2)*t;
    s = sprintf('y = %.6g + (%.6g)*x', c(1), c(2));
end
