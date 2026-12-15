FROM quay.io/pabrahamsson/hugo-asciidoctor:0.172@sha256:e3291728ae4a7375e05130ae725ec304072c21a607cc82814c653a2f3a8e9f8e as BUILDER

ADD . /blog
RUN hugo

FROM quay.io/hummingbird/nginx:1.30@sha256:6a1cb1cc8fb317bd542c7f1846d45646923c64c498a944d2f8341e5daaf3d5cd

LABEL org.opencontainers.image.source https://github.com/pabrahamsson/b42

COPY --from=BUILDER /blog/public/ /usr/share/nginx/html/
COPY ./nginx.conf /etc/nginx/nginx.conf
