FROM quay.io/pabrahamsson/hugo-asciidoctor:0.171@sha256:cf7b88e9a56b951251345356f7d68e2960a84ce141ace277ff9947b18e1ff734 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:cd80f7ab80de1f0a8bbc80eee6322ce684a62baf4efed6bef4a67a5cabf08d71

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
