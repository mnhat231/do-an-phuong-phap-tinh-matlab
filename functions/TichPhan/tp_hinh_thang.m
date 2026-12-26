function [I, c] = tp_hinh_thang(y, h)
    n = numel(y) - 1;
    c = [1, 2*ones(1, n-1), 1];
    I = h/2*sum(c.*y);
end
