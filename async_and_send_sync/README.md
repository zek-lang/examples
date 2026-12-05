# `async_and_send_sync`

Ví dụ minh họa an toàn đồng thời và lập trình bất đồng bộ ở tầng ngôn ngữ **Zek**:

- Tự động dẫn xuất `Send`/`Sync` đệ quy trên `SafeJob` (`i32` + `String` + `Vec<i32>`) và kiểm tra ràng buộc `T: Send + Sync` trong `ChannelBox<T>` & `require_send_sync`.
- Khai báo phủ định `impl !Send for LocalGuard {}` và `impl !Sync for LocalGuard {}` ngăn chia sẻ qua ranh giới luồng lúc biên dịch.
- `async fn`, `.await`, `block_on(...)` và cơ chế tự động hủy `Future<T>` chưa được chờ (*unawaited drop*) không rò rỉ bộ nhớ.

## Chạy với Keg

```sh
KEG_CMD=check KEG_DIR=. keg
KEG_CMD=run KEG_DIR=. keg
```
