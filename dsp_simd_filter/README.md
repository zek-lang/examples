# `dsp_simd_filter`

Ví dụ xử lý tín hiệu số (**DSP**) và vector hóa **SIMD** không cấp phát động (`#[no_alloc]`) bằng **Zek**:

- Sinh bảng tra cứu hệ số lọc `FIR_LUT` tại thời điểm biên dịch bằng `comptime` (`const FIR_LUT: [f32; 4] = comptime [...]`), đặt thẳng vào phân đoạn `.rodata` không tốn SRAM hay chi phí khởi tạo runtime.
- Thực thi phép nhân-cộng dồn (`f32x4_fma`) và tích vô hướng (`f32x4_dot`) trên thanh ghi SIMD 128-bit `f32x4`.
- Phối trộn tín hiệu số nguyên an toàn chống tràn qua `i32x4_sat_add` / `dsp_i32x4_sat_mix`.
- Xác minh đáp ứng hội tụ của bộ lọc 8 bậc `fir8_step` (`std.dsp.filter`) với hàm `#[no_alloc]` đảm bảo 0-heap toàn đồ thị gọi.

## Biên dịch và chạy kiểm chứng

Biên dịch tối ưu `-O3` (truyền `--root` trỏ tới thư mục chứa `std/` và `src/`):

```sh
zekc build -O3 --root . src/main.zek -o target/dsp_simd_filter < /dev/null
./target/dsp_simd_filter < /dev/null
```

Kết quả mong đợi trên `stderr`: `ok:0` với mã thoát `0`.
