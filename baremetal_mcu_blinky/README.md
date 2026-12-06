# `baremetal_mcu_blinky`

Ví dụ firmware **bare-metal** (`--no-std`, `#[no_main]`) viết bằng **Zek** cho vi điều khiển **ARM Cortex-M4F** (`thumbv7em-none-eabihf`):

- Cấu hình bố cục bộ nhớ Flash (`256 KiB` tại `0x08000000`) và SRAM (`64 KiB` tại `0x20000000`) trong [linker.ld](linker.ld) với các phân đoạn `.isr_vector`, `.text`, `.rodata`, `.data`, `.bss`.
- Khai báo mục tiêu dựng nhúng trong [Keg.toml](Keg.toml) (`no-std = true`, `target = "thumbv7em-none-eabihf"`, `mcpu = "cortex-m4"`, `linker-script = "linker.ld"`).
- Sử dụng thanh ghi MMIO định kiểu phân quyền đọc/ghi (`std.hal.mmio`) và trình điều khiển GPIO (`std.hal.gpio`) hoàn toàn không cấp phát heap (`#[no_alloc]`), đi kèm `#[panic_handler]` và trình phục vụ ngắt `#[interrupt] SysTick_Handler`.

## Biên dịch tệp đối tượng (`.o`) cho ARM Cortex-M4

Biên dịch trực tiếp bằng `zekc` (chú ý truyền `--root` trỏ tới thư mục có chứa `std/` và `src/`):

```sh
zekc build --no-std --target=thumbv7em-none-eabihf --mcpu=cortex-m4 --emit=obj -Os --root . src/main.zek -o target/baremetal_mcu_blinky.o < /dev/null
```

Hoặc dựng thông qua trình quản lý gói `keg`:

```sh
keg build --no-std --target=thumbv7em-none-eabihf --emit=obj < /dev/null
```

Kiểm tra bảng ký hiệu không chứa hàm `libc`/`heap` (`malloc`, `free`, `printf`) và đo kích thước bộ nhớ Flash/RAM:

```sh
llvm-nm target/baremetal_mcu_blinky.o
llvm-size target/baremetal_mcu_blinky.o
```
