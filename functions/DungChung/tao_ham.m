function f = tao_ham(bieuThuc)
% Đổi chuỗi như 'x^3 - x - 2' thành hàm số tính được trên vector
    s = regexprep(strtrim(char(bieuThuc)), '(?<!\.)([*/^])', '.$1');
    if isempty(s), error('Chưa nhập hàm số.'); end
    g = str2func(['@(x) ' s]);
    f = @(x) g(x) + 0*x;
end
