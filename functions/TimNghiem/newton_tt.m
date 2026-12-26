function [x, H] = newton_tt(f, a, b, tol)
% H = [k, x_k, f(x_k), f'(x_k), x_(k+1), sai số]
    d = 1e-4;
    if f(a)*(f(a+d) - 2*f(a) + f(a-d)) > 0, x0 = a; else, x0 = b; end   % điều kiện Fourier
    H = zeros(0, 6);
    for k = 1:100
        h = 1e-6*max(1, abs(x0));
        fx = f(x0); df = (f(x0+h) - f(x0-h))/(2*h);
        if df == 0, error('Đạo hàm bằng 0, Newton dừng.'); end
        x = x0 - fx/df;
        if ~isreal(x) || ~isfinite(x), error('Newton phân kỳ.'); end
        saiSo = abs(x - x0);
        H(end+1, :) = [k, x0, fx, df, x, saiSo];
        if saiSo < tol, return; end
        x0 = x;
    end
    error('Newton không hội tụ sau 100 lần.');
end
