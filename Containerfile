FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:74193dfea934d36d9ab3d5be8d05094cec7a39f9e2c8ea6e5c3a805886a4da63 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:fcd0528377881799497db3a007d546d16779830167d189c13379ccd06e34381e

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
