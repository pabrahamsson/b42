FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:d6503c612f235b564d1b1d85550ca8e6bc622f1f5db9ab45dd59c6e327cbda03 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:fcd0528377881799497db3a007d546d16779830167d189c13379ccd06e34381e

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
