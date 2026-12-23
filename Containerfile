FROM quay.io/pabrahamsson/hugo-asciidoctor:0.173@sha256:77c269397446b178ca17c6ad01e752dd8822f279cf095e052f3f857c89cc82bb as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:e83acc4140a9c838bd0552272f297ab38de0b56162cc8776a8d95c179c91edf9

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
