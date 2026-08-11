FROM ubuntu:22.04

# 1. Update sistem dan install OpenSSH Server
RUN apt-get update && apt-get install -y openssh-server

# 2. Buat folder wajib untuk menjalankan SSH
RUN mkdir /var/run/sshd

# 3. Ubah konfigurasi SSH agar mengizinkan login akun 'root' menggunakan password
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# 4. Buka port 22 agar bisa diakses dari luar (Nantinya di-proxy oleh Railway)
EXPOSE 22

# 5. Perintah saat container menyala: 
# Ganti password root dengan variabel SSH_PASSWORD dari bot, lalu jalankan SSH
CMD echo "root:${SSH_PASSWORD:-password_default_123}" | chpasswd && /usr/sbin/sshd -D
