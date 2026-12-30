# Changelog

All notable changes to this project are listed here. Versions follow
[semantic versioning](https://semver.org/). A change that needs action when
upgrading (a changed volume, a renamed setting) only comes with a new major
version.

## [1.2.2] - 2026-12-30

### Changed
- Updated distribution packages, picked up by rebuilding the image:
  - `musl` 1.2.6-r5

## [1.2.1] - 2026-12-27

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `d72df6c` to `3e4a912`

## [1.2.0] - 2026-12-22

### Security
- The private key is never readable for others while it is taken over from
  `/certs`.
- The `cosign verify` pattern in SECURITY.md is anchored.

### Added
- Unraid template: field "Port (bridge only)", 6443. With the network type
  bridge the endpoint was not reachable.

### Fixed
- If `cert.crt` and `cert.key` are links to missing files (a volume that isn't
  mounted, for example), the container stops with an error instead of creating
  a certificate with a new fingerprint. An existing certificate is never
  replaced.
- A mounted `/certs` without a certificate is named in the log with a warning
  before a new one is created.
- A valid key pair in a read-only `/config/keys` works.
- Key pairs in DER format stop the start with a message that nginx needs PEM.
  nginx could not start with them before either.
- The health check no longer depends on the HTTP answer, so changing it in the
  nginx site doesn't make the container unhealthy.
- nginx's default site can't come back on port 80 with a package upgrade in
  the build.

## [1.1.13] - 2026-12-20

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `02e0694` to `d72df6c`

## [1.1.12] - 2026-12-18

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `busybox-binsh` 1.37.0-r35 (CVE-2026-124747)
  - `busybox` 1.37.0-r35 (CVE-2026-124747)
  - `ssl_client` 1.37.0-r35 (CVE-2026-124747)

## [1.1.11] - 2026-12-17

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `busybox` 1.37.0-r34 (CVE-2026-38753, CVE-2026-38754)

## [1.1.10] - 2026-12-12

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `bf2c4f9` to `02e0694`

## [1.1.9] - 2026-12-11

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `nginx` 1.30.9-r0 (CVE-2026-137663, CVE-2026-141128, CVE-2026-141132, CVE-2026-141133, CVE-2026-141135, CVE-2026-141138)

## [1.1.8] - 2026-12-08

### Docs
- Plainer wording in the README.

### Changed
- Updated distribution packages, picked up by rebuilding the image:
  - `nginx` 1.30.8-r2

## [1.1.7] - 2026-12-04

### Changed
- Dependabot waits 7 days after a release before it proposes it and opens
  one grouped pull request per ecosystem.
- The Trivy scan runs in a job of its own with read-only access and a pinned
  Trivy version; a manual run on `main` publishes `sha-<commit>` and no
  longer `latest`, which comes with release tags only.

## [1.1.6] - 2026-12-03

### Changed
- Rebuilt on the newest digest of the 3.24 Alpine nginx base image.

## [1.1.5] - 2026-12-01

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `busybox` 1.37.0-r32 (CVE-2026-140044)
  - `libcrypto3` 3.5.9-r2 (CVE-2026-124709)
  - `libssl3` 3.5.10-r0 (CVE-2026-107494, CVE-2026-120666, CVE-2026-121482, CVE-2026-84785, CVE-2026-84786)
  - `libssl3` 3.5.9-r2 (CVE-2026-124709)
  - `nginx` 1.30.8-r1
  - `openssl` 3.5.10-r0 (CVE-2026-107494, CVE-2026-120666, CVE-2026-121482, CVE-2026-84785, CVE-2026-84786)
  - `openssl` 3.5.9-r2 (CVE-2026-124709)

## [1.1.4] - 2026-11-28

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `5b2d1ce` to `b30c411`

## [1.1.3] - 2026-11-26

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `nginx` 1.30.8-r0 (CVE-2026-132779)

## [1.1.2] - 2026-11-21

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `4b0b5c6` to `5b2d1ce`

## [1.1.1] - 2026-11-19

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `58d1204` to `4b0b5c6`

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `libssl3` 3.5.9-r1 (CVE-2026-107496, CVE-2026-88822, CVE-2026-88823, CVE-2026-95691, CVE-2026-95692)
  - `nginx` 1.30.7-r0 (CVE-2026-113425, CVE-2026-118899, CVE-2026-121810, CVE-2026-123007, CVE-2026-123633, CVE-2026-123634)
  - `openssl` 3.5.9-r1 (CVE-2026-107496, CVE-2026-88822, CVE-2026-88823, CVE-2026-95691, CVE-2026-95692)

## [1.1.0] - 2026-11-13

### Added
- A `WARNING` with both fingerprints when a different certificate is mounted at
  `/certs` than the one in `/config/keys`; the one in `/certs` was ignored
  without a hint before. The README explains how to switch.
- The log shows when the certificate expires and warns 90 days before (and
  after) the end date. The README has sections on switching and renewing the
  certificate.
- A start that was stopped between moving the key and the certificate into
  place is finished on the next start.

### Fixed
- The health check verifies that nginx serves the certificate in
  `/config/keys` and that the key belongs to it, not only that nginx answers.
- A stopped first start or takeover no longer leaves half a key pair behind (the
  files are written under temporary names and moved), and the message for an
  existing half pair names the missing file.
- nginx logging is set in `nginx.conf` (`error_log stderr`, `access_log off`)
  instead of links to `/dev/null` and `/dev/stderr` in `/config/log/nginx`:
  those links made the base image hand `/dev/null` in the container to `abc`.
  The links of 1.0.13 are removed.
- The base image's PHP init step no longer creates `php-local.ini`, `www2.conf`
  and a PHP error log in `/config`.
- Init messages carry a timestamp and openssl's progress dots are gone from
  the log.

### Docs
- The README has the architecture and tag table, a compose example, a note on
  Community Applications, the `br0` hint (also in the Unraid template: on a
  host without `br0` the network becomes "none"), and the advice to delete the
  old `certs` folder after the takeover.
- SECURITY.md no longer calls the logged fingerprint a problem, and says that
  ports 80 and 443 are only declared by the base image, not listening.

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `git-init-template` 2.54.1-r0 (CVE-2026-105437, CVE-2026-111760, CVE-2026-114466)
  - `git` 2.54.1-r0 (CVE-2026-105437, CVE-2026-111760, CVE-2026-114466)

## [1.0.13] - 2026-11-10

### Fixed
- nginx now logs errors to the container log (`docker logs`) instead of files
  in `/config/log/nginx/` that nothing rotated. The access log is dropped: it
  held only the health check's request every 30 seconds, since WARP clients
  only do the TLS handshake. `access.log` and `error.log` of earlier versions
  are replaced by links, and any rotated copies next to them (`*.log.1`,
  `*.gz`) can be deleted.
- The key step stops with an `ERROR:` line when it can't create or copy the key
  pair, read-only `/config/keys` for example, instead of printing an empty
  fingerprint and reporting success.
- The comment in `session-tickets.conf` no longer names an outdated nginx
  version or a session cache that isn't configured.

### Changed
- The smoke test probes port 443 inside the container, fails with a message
  (and the container log) when the container doesn't come back after a restart,
  the served certificate can't be read or `docker run` fails, and covers a
  read-only `/config/keys`.

## [1.0.12] - 2026-11-07

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `aaa4ee5` to `58d1204`

## [1.0.11] - 2026-11-03

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `libexpat` 2.10.0-r0 (CVE-2026-117610, CVE-2026-118370)

## [1.0.10] - 2026-10-31

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `69428c2` to `aaa4ee5`

## [1.0.9] - 2026-10-26

### Security
- Security updates of the distribution packages, picked up by rebuilding the image:
  - `curl` 8.23.0-r0 (CVE-2026-92392)
  - `libcurl` 8.23.0-r0 (CVE-2026-92392)

## [1.0.8] - 2026-10-24

### Changed
- Updated dependencies:
  - linuxserver/baseimage-alpine-nginx from `bd4a0c6` to `69428c2`

## [1.0.7] - 2026-10-22

### Security
- nginx 1.30.6, now in Alpine 3.24. It fixes CVE-2026-97629 (session
  forgery with TLS session tickets), CVE-2026-93479, CVE-2026-95101,
  CVE-2026-97205, CVE-2026-15176 and CVE-2026-90439. 1.0.6 already had
  session tickets off and doesn't use the features the others need; the
  tickets stay off.
- musl 1.2.6-r3 (CVE-2026-107891).

## [1.0.6] - 2026-10-22

### Security
- PHP is no longer in the image. The base image ships PHP 8.5 with PHP-FPM,
  but this container never ran it: the PHP-FPM service was already switched
  off and the site is plain nginx. The PHP security release of 2026-10-21
  (remote code execution) therefore never applied here; removing PHP just
  means no future PHP flaw can either.
- TLS session tickets are off (`ssl_session_tickets off`). nginx 1.30.6
  fixes a session forgery with tickets (CVE-2026-97629), and Alpine 3.24
  still ships 1.30.4. The setting is part of the image, not of `/config`,
  so existing installations get it without changes. The other fixes in
  nginx 1.30.6 concern features this container doesn't use (`alias` with
  `rewrite`, variables, HTTP/3, AIO).

## [1.0.5] - 2026-10-19

### Changed
- The log names the version at start
  (`cf-managed-network-endpoint 1.0.5 starting`).
- The Unraid template and the `docker run` example add
  `--security-opt no-new-privileges`. Existing containers keep working
  without it; add it under Extra Parameters if you like.
- A `docker-compose.yml` is in the repository.

## [1.0.4] - 2026-10-17

### Changed
- The image is built on the current `baseimage-alpine-nginx` 3.24 release,
  with the latest Alpine package updates.

## [1.0.3] - 2026-10-12

### Changed
- The image is built on the current `baseimage-alpine-nginx` 3.24 release,
  with the latest Alpine package updates.

## [1.0.2] - 2026-10-04

### Security
- The image installs Alpine's security fixes at build time instead of
  waiting for a new base image. 1.0.1 shipped `pcre2` 10.48 and
  `apache2-utils` 2.4.68 with eight known high-severity issues; the build
  now gets the fixed versions (10.49 and 2.4.69 or newer).

## [1.0.1] - 2026-10-04

### Changed
- The container log starts with a TomJoad Images banner instead of the
  base image's "custom build" one.

## [1.0.0] - 2026-10-03

### Changed
- **Built on linuxserver.io's `baseimage-alpine-nginx`** (s6-overlay, `abc`
  user, docker mods). nginx no longer runs as root.
- **New volume `/config` replaces `/certs`.** The key pair lives in
  `/config/keys` as `cert.crt` and `cert.key`, owned by `abc`; the nginx
  config is in `/config/nginx` and can be edited.
- `PUID`, `PGID`, `UMASK` and `TZ` are supported. The Unraid template uses
  `99`, `100`, `002`.
- The Unraid template no longer sets `--restart` in Extra Parameters; Unraid
  manages restarts itself.

### Upgrading from 0.x
Keep the certificate, and with it the fingerprint: mount a folder at
`/config` **and** leave your old `/certs` volume mounted for the first start.
The certificate is copied to `/config/keys` once, with the same fingerprint.
Afterwards `/certs` can be removed. Check that the log shows the fingerprint
you have in Cloudflare.

### Added
- Smoke test on every push and pull request: health endpoint, certificate
  and fingerprint stability across a restart, plus `gitleaks`.
- Images with SBOM and provenance, scanned with Trivy, signed with cosign.
- `SECURITY.md`, issue templates, Dependabot for Docker and GitHub Actions.

[1.2.2]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.2.1...v1.2.2
[1.2.1]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.13...v1.2.0
[1.1.13]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.12...v1.1.13
[1.1.12]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.11...v1.1.12
[1.1.11]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.10...v1.1.11
[1.1.10]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.9...v1.1.10
[1.1.9]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.8...v1.1.9
[1.1.8]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.7...v1.1.8
[1.1.7]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.6...v1.1.7
[1.1.6]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.5...v1.1.6
[1.1.5]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.4...v1.1.5
[1.1.4]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.3...v1.1.4
[1.1.3]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.2...v1.1.3
[1.1.2]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.1...v1.1.2
[1.1.1]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.13...v1.1.0
[1.0.13]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.12...v1.0.13
[1.0.12]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.11...v1.0.12
[1.0.11]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.10...v1.0.11
[1.0.10]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.9...v1.0.10
[1.0.9]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.8...v1.0.9
[1.0.8]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.7...v1.0.8
[1.0.7]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.6...v1.0.7
[1.0.6]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.5...v1.0.6
[1.0.5]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.4...v1.0.5
[1.0.4]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.3...v1.0.4
[1.0.3]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.2...v1.0.3
[1.0.2]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/Tom-Joad/cf-managed-network-endpoint/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/Tom-Joad/cf-managed-network-endpoint/releases/tag/v1.0.0
