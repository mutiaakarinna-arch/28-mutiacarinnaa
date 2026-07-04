FROM nginx:alpine

ENV TZ=Asia/Jakarta
RUN apk add --no-cache tzdata

COPY html/ /usr/share/nginx/html/

RUN set -x && \
    BUILD_TIME=$(date +"%d %b %Y %H:%M WIB") && \
    SITE_NAME="Mutiakarinna Space" && \
    TAGLINE="Platform belajar cloud computing dan devops" && \
    LAUNCH_DATE="17 Agustus 2026" && \
    OWNER_NAME="Mutiakarinna" && \
    CONTACT_EMAIL="251552010028mutiacarinna@student.stmik.tazkia.ac.id" && \
    sed -i "s|SITE_NAME_PLACEHOLDER|${SITE_NAME}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|TAGLINE_PLACEHOLDER|${TAGLINE}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|LAUNCH_DATE_PLACEHOLDER|${LAUNCH_DATE}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|OWNER_NAME_PLACEHOLDER|${OWNER_NAME}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|CONTACT_EMAIL_PLACEHOLDER|${CONTACT_EMAIL}|g" /usr/share/nginx/html/index.html && \
    sed -i "s|BUILD_TIME_PLACEHOLDER|${BUILD_TIME}|g" /usr/share/nginx/html/index.html

CMD ["/bin/sh", "-c", "sed -i \"s/RUNTIME_ENV_PLACEHOLDER/${RUNTIME_ENV:-production}/g\" /usr/share/nginx/html/index.html && nginx -g 'daemon off;'"]
