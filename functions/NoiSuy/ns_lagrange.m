function p = ns_lagrange(x, y)
    n = numel(x); p = zeros(1, n);
    for i = 1:n
        L = 1;
        for j = [1:i-1, i+1:n]
            L = conv(L, [1 -x(j)]) / (x(i) - x(j));
        end
        p = p + y(i)*L;
    end
end
