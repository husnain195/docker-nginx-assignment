FROM ubuntu:latest

RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/*

RUN rm /etc/nginx/sites-enabled/default

COPY mysite.conf /etc/nginx/conf.d/mysite.conf
COPY index.html /var/www/mysite/index.html

EXPOSE 80

ENTRYPOINT ["nginx", "-g", "daemon off;"]