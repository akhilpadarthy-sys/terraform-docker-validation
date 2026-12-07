FROM nginx:1.28-alpine
COPY index.html /usr/share/nginx/html/index.html
COPY revision.txt /usr/share/nginx/html/revision.txt
