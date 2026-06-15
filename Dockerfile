# 1. Tải image NodeJS bản 24 làm môi trường nền
FROM node:20

# 2. Tạo và chuyển vào thư mục làm việc trong container
WORKDIR /backend_nestjs

# 3. Copy file định nghĩa thư viện vào container trước (để tối ưu cache)
COPY package.json .

# 4. Tăng thời gian chờ kết nối mạng lên 50 phút để tránh lỗi timeout
RUN  yarn config set network-timeout 3000000

# 5. Cài đặt các thư viện cần thiết
RUN yarn install

# 5.1 Set up Prisma
# Copy file prisma schema vào container và chạy lệnh generate để tạo client
COPY prisma ./prisma/
RUN yarn prisma generate

# 6. Copy toàn bộ mã nguồn còn lại vào container
COPY . .

# 7. Build project => Đóng gói source code
RUN yarn run build

# Thông báo container sẽ mở cổng 8080
EXPOSE 8080

# 8. Lệnh chạy server khi container khởi động
CMD ["yarn", "start:prod"]

# --- LỆNH CHẠY TRÊN TERMINAL (Bỏ dấu # ở đầu khi gõ vào Terminal) ---
# Build image:
# docker build . -t img-nestjs

# Run container:
# docker run -d -p 8080:8080 --name cons-nestjs img-beamin