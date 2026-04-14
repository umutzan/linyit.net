FROM nginx:alpine

# Statik dosyaları nginx'e kopyala
COPY . /usr/share/nginx/html/

# Gereksiz dosyaları temizle
RUN rm -rf /usr/share/nginx/html/.claude

# nginx'in 8081 portunu dinlemesi için konfigürasyonu güncelle
RUN sed -i 's/listen\s*80;/listen 8081;/g' /etc/nginx/conf.d/default.conf && \
    sed -i 's/listen\s*\[::\]:80;/listen [::]:8081;/g' /etc/nginx/conf.d/default.conf

EXPOSE 8081

CMD ["nginx", "-g", "daemon off;"]
