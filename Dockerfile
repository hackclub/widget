FROM nginx:1.27-alpine-slim
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public /usr/share/nginx/html
EXPOSE 3000
# Skip the image's entrypoint scripts: they only tweak config we already set, and they crawl on a tiny CPU request.
ENTRYPOINT ["nginx", "-g", "daemon off;"]
