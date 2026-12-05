# `c_ffi_interop`

Ví dụ minh họa giao tiếp ngoại lai **`extern "C"`** hai chiều trong **Zek**:

- Nhập các hàm C từ [`native/helper.c`](native/helper.c) (`c_abs`, `c_add`, `c_mix` 9 tham số, `c_not` trả kiểu `bool`).
- Xuất hàm Zek `zek_scale` cho phía C gọi mà không cần `#[no_mangle]`.
- Ranh giới `extern "C"` chỉ chấp nhận tập kiểu vô hướng ABI `{bool, i32, i64}`.

## Biên dịch và liên kết với Clang

```sh
ZEK_CMD=emit-ll ZEK_ENTRY=src/main.zek ZEK_OUT=target/c_ffi.ll zekc
clang -O2 target/c_ffi.ll native/helper.c -o target/c_ffi_interop
./target/c_ffi_interop
```
