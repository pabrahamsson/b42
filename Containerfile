FROM quay.io/pabrahamsson/hugo-asciidoctor:0.171@sha256:cf7b88e9a56b951251345356f7d68e2960a84ce141ace277ff9947b18e1ff734 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:047971dc00acbda4f90c1d61af255f47fd82976164365e4c0192feba62c75918

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
