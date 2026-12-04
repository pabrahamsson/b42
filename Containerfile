FROM quay.io/pabrahamsson/hugo-asciidoctor:0.171@sha256:e90c6169dc785696c6ce74549736c0b64120cb24ac45c86df5c89b52ef0ac251 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:0383be1a4f5ea0efa66daabbcc35187447f0252cc835da7d3b404dbe1b5585a2

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
