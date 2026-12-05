# Các Dự án Mẫu Ngôn ngữ Zek (`v1.0.0`)

Kho lưu trữ này tập hợp 6 dự án mẫu chuẩn **`Keg.toml` + `src/main.zek`** minh họa đầy đủ các năng lực cốt lõi của **Zek (`Zek Edition 2026`)**, đi kèm công cụ kiểm tra **100% thuần Zek** (`tools/check_examples.zek` + `check.sh`).

## Danh sách Dự án Mẫu

| Dự án | Trọng tâm kỹ thuật | Thư mục |
| --- | --- | --- |
| **`hello_zek`** | `Option<T>`, `Result<T, E>`, toán tử `?`, chuỗi UTF-8 `String`, `output_byte` | [hello_zek/](hello_zek/) |
| **`traits_and_dyn`** | `trait`, `impl`, generics đơn hình hóa, `dyn Trait` / `dyn_box` | [traits_and_dyn/](traits_and_dyn/) |
| **`async_and_send_sync`** | `async fn`, `.await`, `block_on`, `Send` / `Sync`, `impl !Send` | [async_and_send_sync/](async_and_send_sync/) |
| **`wasm32_module`** | Xuất hàm `extern "C" fn` cho `ZEK_TARGET=wasm32`, tính toán thuần | [wasm32_module/](wasm32_module/) |
| **`c_ffi_interop`** | Giao tiếp ABI C `extern "C"` (`{bool, i32, i64}`) cùng `native/helper.c` | [c_ffi_interop/](c_ffi_interop/) |
| **`prod_kv_server`** | Dịch vụ HTTP/1.1 + JSON + KV Store đa endpoint với `Mutex` & `AtomicI64` | [prod_kv_server/](prod_kv_server/) |

## Kiểm tra Cấu trúc & Biên dịch bằng Zek thuần

Kiểm tra cấu trúc và biên dịch thử toàn bộ 6 dự án mẫu qua `check.sh`:

```sh
./check.sh
```

Hoặc chỉ định rõ đường dẫn nhị phân trình biên dịch `zekc` và thư mục chứa `std/`:

```sh
./check.sh --compiler /path/to/zekc --std-root /path/to/zek
```

## Giấy phép

Phát hành theo giấy phép kép **`MIT OR Apache-2.0`** (xem [LICENSE-MIT](LICENSE-MIT) và [LICENSE-APACHE](LICENSE-APACHE)).
