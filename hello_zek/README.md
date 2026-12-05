# `hello_zek`

Ví dụ mở đầu giới thiệu các đặc trưng cốt lõi của **Zek**:

- Kiểu dữ liệu đại số dựng sẵn `Option<T>` và `Result<T, E>`.
- Toán tử lan truyền lỗi `?` tự động giải phóng biến sở hữu `guard` khi thoát sớm.
- Chuỗi UTF-8 kiểm định `String::from(...)` và xuất byte chuẩn qua `bytes(...)` + `output_byte(...)`.

## Chạy với Keg

```sh
KEG_CMD=check KEG_DIR=. keg
KEG_CMD=run KEG_DIR=. keg
```
