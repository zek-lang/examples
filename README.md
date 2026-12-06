# Các Dự án Mẫu Ngôn ngữ Zek (`v1.0.0`)

Kho lưu trữ này tập hợp 9 dự án mẫu chuẩn **`Keg.toml` + `src/main.zek`** minh họa đầy đủ các năng lực cốt lõi và nhúng/phần cứng của **Zek (`Zek Edition 2026`)**, đi kèm công cụ kiểm tra **100% thuần Zek** (`tools/check_examples.zek` + `check.sh`).

## Danh sách Dự án Mẫu

| Dự án | Trọng tâm kỹ thuật | Thư mục |
| --- | --- | --- |
| **`hello_zek`** | `Option<T>`, `Result<T, E>`, toán tử `?`, chuỗi UTF-8 `String`, `output_byte` | [hello_zek/](hello_zek/) |
| **`traits_and_dyn`** | `trait`, `impl`, generics đơn hình hóa, `dyn Trait` / `dyn_box` | [traits_and_dyn/](traits_and_dyn/) |
| **`async_and_send_sync`** | `async fn`, `.await`, `block_on`, `Send` / `Sync`, `impl !Send` | [async_and_send_sync/](async_and_send_sync/) |
| **`wasm32_module`** | Xuất hàm `extern "C" fn` cho `ZEK_TARGET=wasm32`, tính toán thuần | [wasm32_module/](wasm32_module/) |
| **`c_ffi_interop`** | Giao tiếp ABI C `extern "C"` (`{i32, i64, u8, bool, f32, f64}`) hợp nhất trên backend C & LLVM (`ZEK_LINK`) cùng `native/helper.c` | [c_ffi_interop/](c_ffi_interop/) |
| **`prod_kv_server`** | Dịch vụ HTTP/1.1 + JSON + KV Store đa endpoint với `Mutex` & `AtomicI64` | [prod_kv_server/](prod_kv_server/) |
| **`baremetal_mcu_blinky`** | Firmware bare-metal `--no-std` ARM Cortex-M4 (`thumbv7em-none-eabihf`), `linker.ld`, `#[interrupt]`, `std.hal.mmio` & `std.hal.gpio` | [baremetal_mcu_blinky/](baremetal_mcu_blinky/) |
| **`dsp_simd_filter`** | Xử lý tín hiệu số `#[no_alloc]`: `comptime` LUT `.rodata`, SIMD `f32x4` (`fma`/`dot`), `i32x4_sat_add` & `fir8_step` | [dsp_simd_filter/](dsp_simd_filter/) |
| **`edge_rt_controller`** | Bộ điều khiển vòng kín thời gian thực `#[no_alloc]`: `DmaRingU32` SPSC + PID anti-windup + Edge AI `u8x16_dot_i32` | [edge_rt_controller/](edge_rt_controller/) |

## Đặc tính Hệ sinh thái & Kiểm chứng (`v1.0.0`)

- **Kiểm định toàn vẹn:** `44` ca kiểm thử tích hợp thuần Zek, **`30/30` ca `zekub`** (`12` compile-reject, `8` runtime trap `125`, `10` ASan/UBSan sạch), **`15` mẫu fuzz-smoke** trong `release_gate`.
- **Backend & Hiệu năng:** BSS tĩnh chỉ **`16 KiB`**, hỗ trợ đầy đủ số thực IEEE 754 `f32`/`f64` (bão hòa `NaN -> 0`) trên cả C & LLVM; hiệu năng CPU modulo (`58.99 ms` vs `59.00 ms`), `Lanes8` (`18.24 ms` vs `18.49 ms`), mảng cố định (`3.91 ms` vs `3.90 ms`) và `AtomicI64` (`3.15 ms` vs `3.14 ms`) ngang bằng `rustc -O3`.

## Kiểm tra Cấu trúc & Biên dịch bằng Zek thuần

Kiểm tra cấu trúc và biên dịch thử toàn bộ 9 dự án mẫu qua `check.sh`:

```sh
./check.sh < /dev/null
```

Hoặc chỉ định rõ đường dẫn nhị phân trình biên dịch `zekc` và thư mục chứa `std/`:

```sh
./check.sh --compiler /path/to/zekc --std-root /path/to/zek < /dev/null
```

## Giấy phép

Phát hành theo giấy phép kép **`MIT OR Apache-2.0`** (xem [LICENSE-MIT](LICENSE-MIT) và [LICENSE-APACHE](LICENSE-APACHE)).
