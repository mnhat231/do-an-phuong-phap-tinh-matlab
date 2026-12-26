function d = dh_lui(v, h, bac)
    if bac == 1, d = (v(0) - v(-1))/h; else, d = (3*v(0) - 4*v(-1) + v(-2))/(2*h); end
end
