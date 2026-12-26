function v = doc_mang(s)
    v = str2double(regexp(strtrim(regexprep(char(s), '[\[\]]', ' ')), '[,;\s]+', 'split'));
    if any(isnan(v)), error('Dữ liệu phải là các số, cách nhau bởi dấu cách hoặc phẩy.'); end
end
