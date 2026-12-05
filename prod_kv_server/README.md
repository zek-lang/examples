# `prod_kv_server`

Dịch vụ **HTTP/1.1 + JSON Key-Value Store** mẫu chuẩn sản xuất viết bằng **Zek**:

- Đồng bộ hóa đa luồng bằng `std.sync.mutex` (`Mutex`) và thống kê nguyên tử bằng `std.sync.atomic` (`AtomicI64`).
- Xử lý kết nối TCP non-blocking + phân tích HTTP/1.1 bằng `std.net.tcp` và `std.net.http`.
- Hỗ trợ 6 điểm cuối (*endpoints*):
  - `GET /health` → `{"status":"ok","service":"prod_kv_server"}`
  - `PUT /kv/<key>` → lưu giá trị từ `{"value":"..."}` hoặc văn bản thô
  - `GET /kv/<key>` → truy xuất JSON `{"key":"...","value":"..."}`
  - `DELETE /kv/<key>` → xóa khóa
  - `GET /metrics` → tổng số yêu cầu, PUT/GET/DELETE, lỗi và số khóa đang lưu
  - `POST /shutdown` → dừng máy chủ an toàn và giải phóng sạch tài nguyên

## Biên dịch và chạy qua đường ống LLVM

```sh
ZEK_KV_PORT=0 ZEK_CMD=emit-ll ZEK_ENTRY=src/main.zek ZEK_OUT=target/prod_kv_server.ll zekc
clang -O2 target/prod_kv_server.ll runtime/zek_sys_thread.c runtime/zek_sys_net.c -lpthread -o target/prod_kv_server
./target/prod_kv_server
```
