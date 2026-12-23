FROM quay.io/pabrahamsson/hugo-asciidoctor:0.173@sha256:77c269397446b178ca17c6ad01e752dd8822f279cf095e052f3f857c89cc82bb as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:9a5aeb737bd5940146507f0bdd0c3c1909ea4b7dcd8fa814f75414d21f77e483

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
