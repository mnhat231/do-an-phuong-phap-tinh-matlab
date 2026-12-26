function [x, H] = lap_don(phi, x0, tol)
% H = [k, x_k, x_(k+1), sai số]
    H = zeros(0, 4);
    for k = 1:500
        x = phi(x0);
        if ~isreal(x) || ~isfinite(x), error('Phép lặp phân kỳ, hãy đổi φ(x).'); end
        saiSo = abs(x - x0);
        H(end+1, :) = [k, x0, x, saiSo];
        if saiSo < tol, return; end
        x0 = x;
    end
    error('Lặp không hội tụ sau 500 lần, hãy đổi φ(x).');
end
