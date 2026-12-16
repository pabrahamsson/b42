FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:0dd216049c55d48245febd26ead0151a88acdf146ef5b0274aa2a7c7afddc4e8 as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:16720b25743453dffa70b573197e7bae614e0f41a4b345d9be6e85f101846ba9

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
