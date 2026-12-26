function p = ns_newton(x, y)
    n = numel(x); d = y;
    for j = 2:n
        d(j:n) = (d(j:n) - d(j-1:n-1)) ./ (x(j:n) - x(1:n-j+1));
    end
    p = d(n);
    for k = n-1:-1:1
        p = conv(p, [1 -x(k)]); p(end) = p(end) + d(k);
    end
end
