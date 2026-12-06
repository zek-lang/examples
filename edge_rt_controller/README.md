# `edge_rt_controller`

Ví dụ bộ điều khiển thời gian thực biên (**Edge Real-Time Controller**) không cấp phát động (`#[no_alloc]`) bằng **Zek**:

- **Đệm vòng DMA SPSC 0-heap (`std.hal.dma`):** Dùng `DmaRingU32` (`#[repr(C, align(16))]`) với hàng rào bộ nhớ `compiler_fence()` + `dma_fence()` để truyền khung mẫu ADC giữa ngắt/DMA và vòng điều khiển, đồng thời kiểm chứng phát hiện tràn đệm (`dropped_count`).
- **Lọc nhiễu & Điều khiển vòng kín (`std.dsp.filter`):** Kết hợp tiền lọc `FirFilter8` (`fir8_step`) và bộ điều khiển `PidController` có kẹp bão hòa đầu ra và chống tràn tích phân (`anti-windup`).
- **Suy luận Edge AI lượng tử hóa (`u8x16` & `i8`):** Lượng tử hóa giá trị đo sang số nguyên 8-bit (`quantize_f32_to_i8`) và tính điểm phân loại bằng tích vô hướng SIMD `u8x16_dot_i32` / `edge_u8x16_score` cùng `dot_i8_vec8`.

## Biên dịch và chạy kiểm chứng

```sh
zekc build -O2 --root . src/main.zek -o target/edge_rt_controller < /dev/null
./target/edge_rt_controller < /dev/null
```

Kết quả mong đợi trên `stderr`: `ok:0` với mã thoát `0`.
