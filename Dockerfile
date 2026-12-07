FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

RUN sed -i 's/listen[[:space:]]*80;/listen 4000;/g; s/listen[[:space:]]*\[::\]:80;/listen [::]:4000;/g' /etc/nginx/conf.d/default.conf

EXPOSE 4000
