FROM quay.io/pabrahamsson/hugo-asciidoctor:0.173@sha256:e711908198dad51820d36f70236feea3532c2681a0a91efdb072bf6e1223a076 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:917d9a136ebb2efd7fa02569c1b8b2194bdfca837797cc67938c1a16d0919143

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
