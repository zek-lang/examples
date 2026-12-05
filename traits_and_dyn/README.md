# `traits_and_dyn`

Ví dụ trình bày hai cơ chế đa hình trong **Zek**:

1. **Điều phối tĩnh (*Static Dispatch*)**: `static_peek::<Wrapper<BatchWorker>>` đơn hình hóa lúc biên dịch, không tốn chi phí bảng hàm ảo (*vtable*).
2. **Phân phối động (*Dynamic Dispatch*)**: `dyn Worker` khởi tạo qua `expr as dyn Worker`, `dyn_box(expr)` và `dyn_box::<Worker>(expr)` kèm `ref_dyn Worker`, tự giải phóng sạch cấu trúc chứa `String` qua `drop` của vtable.

## Chạy với Keg

```sh
KEG_CMD=check KEG_DIR=. keg
KEG_CMD=run KEG_DIR=. keg
```
