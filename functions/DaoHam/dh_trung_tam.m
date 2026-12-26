function d = dh_trung_tam(v, h, ~)
    d = (v(1) - v(-1))/(2*h);   % công thức trung tâm có sai số O(h^2)
end
