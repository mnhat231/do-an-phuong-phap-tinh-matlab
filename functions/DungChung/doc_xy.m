function [x, y] = doc_xy(sx, sy)
    x = doc_mang(sx); y = doc_mang(sy);
    if numel(x) ~= numel(y) || numel(x) < 2, error('x và y phải cùng số phần tử (ít nhất 2).'); end
    if numel(unique(x)) ~= numel(x), error('Các giá trị x không được trùng nhau.'); end
    [x, k] = sort(x); y = y(k);
end
