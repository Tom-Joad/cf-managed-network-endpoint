# linuxserver.io's Alpine 3.24 + nginx base: s6-overlay, PUID/PGID/UMASK/TZ,
# the abc user and docker mods, as in every linuxserver.io container.
# Pinned by digest (a multi-arch index); Dependabot proposes new digests.
FROM ghcr.io/linuxserver/baseimage-alpine-nginx:3.24@sha256:d72df6c8468c0ac9bfb19114dcc6e5129ff6a32dd713536bb75199d427e2d955

# image.source is what makes a GHCR package inherit the repository's
# visibility instead of staying private on its own.
LABEL org.opencontainers.image.source="https://github.com/Tom-Joad/cf-managed-network-endpoint" \
      org.opencontainers.image.title="cf-managed-network-endpoint" \
      org.opencontainers.image.description="TLS endpoint for Cloudflare Zero Trust managed networks: serves a stable self-signed certificate on port 6443" \
      org.opencontainers.image.licenses="MIT"

# The release, passed in by the build workflow; the init step logs it.
ARG VERSION=dev
ENV CFMNE_VERSION="${VERSION}"

# openssl: certificate and fingerprint; curl: health check. Don't rely on the
# base image shipping both. The upgrade picks up Alpine security fixes newer
# than the pinned base image (e.g. pcre2 for nginx). The site is plain nginx,
# so the base image's PHP goes: no PHP flaw can reach this container. The
# base image deletes nginx's default site on port 80; an nginx upgrade could
# bring it back.
RUN apk upgrade --no-cache \
 && rm -f /etc/nginx/http.d/default.conf \
 && apk add --no-cache openssl curl \
 && apk del --no-cache $(grep '^php' /etc/apk/world) $(apk info | grep '^php')

# s6 services and the nginx site (see root/).
COPY root/ /
# The base image also starts PHP-FPM and cron; this container needs neither
# (PHP itself is removed above). Its init-php step is replaced by an empty one.
RUN chmod +x /etc/s6-overlay/s6-rc.d/init-cfmne-keys/run \
              /etc/s6-overlay/s6-rc.d/init-php/run \
              /usr/local/bin/cfmne-healthcheck \
 && rm -f /etc/s6-overlay/s6-rc.d/user/contents.d/svc-php-fpm \
          /etc/s6-overlay/s6-rc.d/user/contents.d/svc-cron

# Stop the container when an init step fails (the default keeps it running).
# The key check relies on it: half a key pair must end in an error, not in a
# container that looks alive and serves nothing.
ENV S6_BEHAVIOUR_IF_STAGE2_FAILS=2

# Only 6443 listens. The base image also declares 80 and 443 (EXPOSE can't be
# undone in a child image); they are metadata, nothing listens there.
EXPOSE 6443

# The key pair (/config/keys) and the nginx config (/config/nginx).
# Keep it: a new key pair means a new fingerprint.
VOLUME /config

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD ["/usr/local/bin/cfmne-healthcheck"]

# The entrypoint stays the base image's /init (s6-overlay), which must run as
# PID 1: don't add `--init` to `docker run`.
