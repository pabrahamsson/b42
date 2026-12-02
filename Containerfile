FROM quay.io/pabrahamsson/hugo-asciidoctor:0.171@sha256:e90c6169dc785696c6ce74549736c0b64120cb24ac45c86df5c89b52ef0ac251 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:109db60921444e9a6b8b192192fb3aeb253a638421c0ec8c124790cd4852fe66

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
