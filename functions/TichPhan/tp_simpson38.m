function [I, c] = tp_simpson38(y, h)
    n = numel(y) - 1;
    if mod(n, 3) ~= 0, error('Simpson 3/8 cần N chia hết cho 3.'); end
    c = 3*ones(1, n+1); c(4:3:n-2) = 2; c([1 end]) = 1;
    I = 3*h/8*sum(c.*y);
end
