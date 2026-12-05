# `wasm32_module`

Ví dụ biên dịch mô-đun tính toán thuần sang WebAssembly **`wasm32-unknown-unknown`** không phụ thuộc `libc` hay hệ điều hành:

- Xuất các hàm `zek_fib`, `zek_array_sum`, `zek_dispatch` qua `extern "C" fn` (backend LLVM gắn thuộc tính `"wasm-export-name"`).
- Mọi nhánh bẫy đều hạ xuống `@llvm.wasm.trap()` thay cho lời gọi POSIX.

## Biên dịch mục tiêu `wasm32`

```sh
ZEK_CMD=emit-ll ZEK_TARGET=wasm32 ZEK_ENTRY=src/main.zek ZEK_OUT=target/wasm32_module.ll zekc
ZEK_CMD=build ZEK_BACKEND=llvm ZEK_TARGET=wasm32 ZEK_OPT_LEVEL=z ZEK_ENTRY=src/main.zek ZEK_OUT=target/wasm32_module.wasm zekc
```
