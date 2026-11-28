# KSeek Project Search

Tìm file nguồn trong một repo mới và lọc file sinh ra theo `.gitignore`.

https://github.com/user-attachments/assets/4cc7d127-4b32-4a42-8bed-3d28ed254903

KSeek thêm cú pháp `f` vào KRunner để tìm gần đúng file và thư mục trong `~/Projects` bằng fd và fzf. Bản repo ghim payload RPM upstream KSeek 1.3.0 cho Fedora x86_64 và cài payload vào dữ liệu người dùng, không thay thế gói hệ thống. [Trình cài với phiên bản và checksum](install.sh)

## Điều kiện

Cần Fedora KDE Plasma 6 chạy Wayland, một phiên KDE đang hoạt động và các tiện ích sau

```bash
sudo dnf install rpm cpio fd-find fzf curl
```

Chạy trình cài bằng người dùng desktop. Thư mục tìm kiếm mặc định là `~/Projects`. Bộ gỡ giữ cấu hình trong `~/.config/kseek/kseek.conf` để dùng lại khi cài.

## Cài lại sau khi reset máy

```bash
cd /path/to/kseek-project-search
./install.sh
```

Đăng xuất rồi vào lại phiên KDE nếu KRunner chưa nạp provider mới.

## Kiểm tra nhanh

Mở KRunner, gõ `f main`, rồi xác nhận kết quả file hoặc thư mục phù hợp trong `~/Projects`. Thử thêm một tên thư mục để chắc rằng kết quả gồm cả directory, không chỉ file.

## Gỡ cài đặt và giới hạn nâng cấp

```bash
./uninstall.sh
```

Bản cài bị giới hạn bởi payload upstream KSeek 1.3.0, checksum trong trình cài và kiến trúc Fedora x86_64. Khi upstream, RPM, fd hoặc fzf thay đổi, cần cập nhật checksum và kiểm tra lại runner trước khi nâng cấp; không dùng `sudo` để cài payload này. [Nguồn cài đặt](install.sh)
