function [x, H] = chia_doi(f, a, b, tol)
% H = [k, a, b, c, f(c), sai số]
    fa = f(a); fb = f(b);
    if ~(fa*fb <= 0), error('f(a) và f(b) phải trái dấu.'); end
    H = zeros(0, 6);
    for k = 1:200
        c = (a + b)/2; fc = f(c); saiSo = (b - a)/2;
        H(end+1, :) = [k, a, b, c, fc, saiSo];
        x = c;
        if fc == 0 || saiSo < tol, return; end
        if fa*fc < 0
            b = c;
        else
            a = c; fa = fc;
        end
    end
    error('Chia đôi chưa đạt sai số sau 200 lần lặp.');
end
