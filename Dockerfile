FROM teddysun/xray:latest

# کپی کردن کانفیگ به داخل کانتینر
COPY config.json /etc/xray/config.json

# باز کردن پورت ۸۰ (رندر خودش این رو مدیریت میکنه)
EXPOSE 80

# اجرای xray
CMD ["/usr/bin/xray", "-config", "/etc/xray/config.json"]