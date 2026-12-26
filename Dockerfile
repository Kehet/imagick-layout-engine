FROM serversideup/php:8.3-cli@sha256:90310b8b4ffc7a253776cefcd2513220824d5f6f39b90bb3b36d9e6786283a33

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
