function d = dh_tien(v, h, bac)
    if bac == 1, d = (v(1) - v(0))/h; else, d = (-v(2) + 4*v(1) - 3*v(0))/(2*h); end
end
