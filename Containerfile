FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:0dd216049c55d48245febd26ead0151a88acdf146ef5b0274aa2a7c7afddc4e8 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:24ce54995f3ba8caa2ce0ac1746e0c247cc82f5dab625eaed11a1e6ac6290e16

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
