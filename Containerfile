FROM fedora:latest
RUN dnf install -y tuxpaint \
    && dnf install -y vim \
    && dnf install -y httpd
RUN echo Assignment4 > myinfo.html
COPY myinfo.html /var/www/html/myinfo.html
RUN systemctl enable httpd
EXPOSE 80
CMD httpd -D FOREGROUND