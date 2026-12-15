FROM nginx:alpine
RUN rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY headers.conf /etc/nginx/headers.conf
COPY index.html 404.html politica-privacidade.html robots.txt sitemap.xml site.webmanifest /usr/share/nginx/html/
COPY public/ /usr/share/nginx/html/public/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
