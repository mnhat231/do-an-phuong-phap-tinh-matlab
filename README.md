# do-an-phuong-phap-tinh-matlab
Đồ án thực hành Phương pháp tính bằng MATLAB App Designer
# Đồ án Thực hành Phương pháp tính (MATLAB)

Khoa Điện tử - Viễn thông, Trường Đại học Khoa học Tự nhiên, ĐHQG-HCM  
Lớp: 24DTV_DKD3

## Giới thiệu
Ứng dụng giải các bài toán Phương pháp tính với giao diện trực quan, vẽ đồ thị, so sánh phương pháp và chế độ Dark/Light.

## Chức năng
| Tab | Phương pháp |
|---|---|
| Tìm nghiệm | Chia đôi, Lặp, Newton |
| Nội suy | Newton, Lagrange |
| Hồi quy | Tuyến tính, hàm mũ, mũ e, Logarit |
| Đạo hàm | Xấp xỉ tiến, lùi, trung tâm |
| Tích phân | Hình thang, Simpson 1/3, Simpson 3/8 |
| Giới thiệu nhóm | Thông tin đề tài và thành viên |

## Cách chạy
1. Bấm **Code → Download ZIP** và giải nén.
2. Mở folder dự án trong MATLAB (đã dùng R2026a).
3. Gõ `DoAnPPT` trong Command Window.

## Cấu trúc dự án
```text
do-an-phuong-phap-tinh-matlab/
├── DoAnPPT.mlapp              # Ứng dụng chính
├── dong_goi_mlapp.m           # Đóng gói mã giao diện thành .mlapp
├── README.md
├── src/
│   └── DoAnPPT.m              # Mã giao diện
└── functions/
    ├── TimNghiem/
    │   ├── giai_tab_nghiem.m  # Xử lý tab Tìm nghiệm
    │   ├── chia_doi.m
    │   ├── lap_don.m
    │   └── newton_tt.m
    ├── NoiSuy/
    │   ├── giai_tab_noisuy.m
    │   ├── ns_newton.m
    │   └── ns_lagrange.m
    ├── HoiQuy/
    │   ├── giai_tab_hoiquy.m
    │   ├── hq_tuyen_tinh.m
    │   ├── hq_mu.m
    │   ├── hq_mu_e.m
    │   └── hq_logarit.m
    ├── DaoHam/
    │   ├── giai_tab_daoham.m
    │   ├── dh_tien.m
    │   ├── dh_lui.m
    │   ├── dh_trung_tam.m
    │   └── lay_nut.m          # Lấy giá trị tại nút dữ liệu
    ├── TichPhan/
    │   ├── giai_tab_tichphan.m
    │   ├── tp_hinh_thang.m
    │   ├── tp_simpson13.m
    │   └── tp_simpson38.m
    └── DungChung/             # Hàm dùng cho nhiều tab
        ├── tao_ham.m          # Đổi chuỗi thành hàm số
        ├── doc_mang.m         # Đọc dãy số
        ├── doc_xy.m           # Đọc dữ liệu x, y
        └── bao_loi.m          # Hiển thị lỗi
```

## Thành viên

| STT | MSSV | Họ và tên | Nhiệm vụ |
|:-:|:-:|---|---|
| 1 | 24207104 | Huỳnh Đức Thắng | Tìm nghiệm, đạo hàm |
| 2 | 24207045 | Lương Chính Tông | Nội suy, hồi quy |
| 3 | 24207030 | Đoàn Minh Nhật | Tích phân, giao diện |

## Ghi chú
Đồ án có tham khảo các đồ án cùng môn về bố cục và cách đóng gói.
