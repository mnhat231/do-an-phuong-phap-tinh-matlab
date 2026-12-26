function [I, c] = tp_simpson13(y, h)
    n = numel(y) - 1;
    if mod(n, 2) ~= 0, error('Simpson 1/3 cần N chẵn.'); end
    c = ones(1, n+1); c(2:2:n) = 4; c(3:2:n-1) = 2;
    I = h/3*sum(c.*y);
end
