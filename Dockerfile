FROM serversideup/php:8.3-cli@sha256:7f59eab69a7247feef2704fdf6fd717851645d91d7c7e44cb7dd76e5335a9ec2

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
