FROM quay.io/pabrahamsson/hugo-asciidoctor:0.174@sha256:561de128e997cad1b69f616dcb241e34f3403675bf1e3dbeac65a4f51582c1be as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:917d9a136ebb2efd7fa02569c1b8b2194bdfca837797cc67938c1a16d0919143

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
