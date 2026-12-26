function r = lay_nut(y, i)
    if i < 1 || i > numel(y), error('Không đủ điểm dữ liệu ở phía cần tính.'); end
    r = y(i);
end
