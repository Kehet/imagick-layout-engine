FROM serversideup/php:8.6-cli@sha256:6bea122faa601a7fde95bb53c08edecaa813d47684793058850524d53fcd15f5

ARG USER_ID
ARG GROUP_ID

USER root

RUN install-php-extensions imagick pcov

RUN apt-get update \
    && apt-get install -y --no-install-recommends fonts-dejavu-core \
    && rm -rf /var/lib/apt/lists/*

RUN docker-php-serversideup-set-id www-data $USER_ID:$GROUP_ID  && \
    docker-php-serversideup-set-file-permissions --owner $USER_ID:$GROUP_ID

USER www-data

WORKDIR /var/www/html

CMD ["composer", "test"]
