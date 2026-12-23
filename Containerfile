FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:be5479d1cd70918ba65a4a5bdf6c971ce7663c37ee362d79b2630dc728d09fc0 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:e83acc4140a9c838bd0552272f297ab38de0b56162cc8776a8d95c179c91edf9

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
