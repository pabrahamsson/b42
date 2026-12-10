FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:74193dfea934d36d9ab3d5be8d05094cec7a39f9e2c8ea6e5c3a805886a4da63 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:047971dc00acbda4f90c1d61af255f47fd82976164365e4c0192feba62c75918

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
