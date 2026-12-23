FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:be5479d1cd70918ba65a4a5bdf6c971ce7663c37ee362d79b2630dc728d09fc0 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:9a5aeb737bd5940146507f0bdd0c3c1909ea4b7dcd8fa814f75414d21f77e483

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
