FROM quay.io/pabrahamsson/hugo-asciidoctor:0.173@sha256:1b5134fe5f35909058ccf33c943c517e4f707a9b72bbae582b16c98e21c7e047 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:917d9a136ebb2efd7fa02569c1b8b2194bdfca837797cc67938c1a16d0919143

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
