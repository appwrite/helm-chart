# Changelog

All notable changes to the Appwrite Helm chart are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the chart follows [Semantic Versioning](https://semver.org/).
Each release's entries are mirrored into the `artifacthub.io/changes`
annotation in `charts/appwrite/Chart.yaml`.

## [Unreleased]

### Changed

- `appwrite/postgres` 0.3.6 ships pgvector 1.0.0 in place of 0.8.7. Existing vector indexes keep working, and `ALTER EXTENSION vector UPDATE` in each database moves its extension version. pgvector 1.0 changes two defaults: HNSW scans are now iterative, which can slow down queries that filter by distance, and IVFFlat probes default to the square root of the index's lists. The [pgvector 1.0 upgrade notes](https://github.com/pgvector/pgvector/blob/v1.0.0/README.md#10) show how to keep the old behaviour.
- `appwrite/browser` 0.4.6 replaces its JavaScript server with one written in Rust; the API Appwrite uses is unchanged. It takes three captures at a time by default and queues the rest, and stops Chromium after five idle minutes. `MAX_CONCURRENT_CAPTURES` and `BROWSER_IDLE_TIMEOUT_MS` in `browser.extraEnv` change that, and 0 turns either off. The image is larger, about 360 MB compressed instead of 257 MB.

### Security

- `chrislusf/seaweedfs` 4.59 (the built-in S3 storage), which clears every fixable high finding in 4.56: CVE-2026-107494, CVE-2026-124709, CVE-2026-124747, CVE-2026-140044, CVE-2026-38754, CVE-2026-97044, CVE-2026-97048, CVE-2026-97049, CVE-2026-97050 and CVE-2026-97053.
- ClickHouse 26.8.75-alpine, the newest patch of the 26.8 LTS line, which clears the high CVE-2026-124747 finding in 26.8.57.
- redis_exporter v1.100.0, now the image without Alpine, which clears every high finding in v1.99.0-alpine: CVE-2026-107494, CVE-2026-116591, CVE-2026-124709, CVE-2026-124747, CVE-2026-140044, CVE-2026-38754, CVE-2026-97044, CVE-2026-97048, CVE-2026-97049, CVE-2026-97050 and CVE-2026-97053. The image no longer has a shell.
- Docker 29.10.2-dind for the executor, which clears the high CVE-2026-116591 finding in 29.10.1. Trivy still reports the other high findings of 29.10.1 in it.
- `appwrite/postgres` 0.3.6 and `appwrite/exiftool` 0.1.8, rebuilt with Go 1.27.5 and shadow 4.17.5-0+deb13u1, which clears the high CVE-2026-150246, CVE-2026-97044, CVE-2026-97048, CVE-2026-97049, CVE-2026-97050 and CVE-2026-97053 findings in 0.3.5 and 0.1.7.
- `appwrite/autogravity` 0.0.15, rebuilt with Go 1.26.12 and shadow 4.13.1+dfsg1-0+deb12u1, which clears the high CVE-2026-150246, CVE-2026-97044, CVE-2026-97048, CVE-2026-97049 and CVE-2026-97053 findings in 0.0.14.
- `appwrite/embedding` 0.4.4, rebuilt with shadow 4.17.5-0+deb13u1, which clears the high CVE-2026-150246 finding in 0.4.3.
- `appwrite/postgres` 0.3.7, rebuilt with MariaDB client libraries 1:11.8.10+ds-0+deb13u1, which clears the high CVE-2026-101679, CVE-2026-101775 and CVE-2026-101796 findings in 0.3.6. It also picks up PostGIS 3.7.1 and GDAL 3.13.4.
- Console 1.2.534-self-hosted, which no longer ships `tar` 8.0.2, for CVE-2026-162048 and CVE-2026-162092.
- `appwrite/browser` 0.4.6, with `ws` 7.5.16 and 8.23.4 and shadow 4.17.5-0+deb13u1, which clears the high CVE-2026-162250, CVE-2026-162251, CVE-2026-162252, CVE-2026-162253 and CVE-2026-150246 findings in 0.3.23.
- `appwrite/geo` 0.3.19, rebuilt with sqlite-libs 3.54.1-r2 and Go 1.27.5, which clears the high CVE-2026-154739, CVE-2026-154740, CVE-2026-97044, CVE-2026-97048, CVE-2026-97049, CVE-2026-97050 and CVE-2026-97053 findings in 0.3.17. It also moves to PHP 8.5.14 and Swoole 6.3.0.
- Executor 1.3.13, rebuilt with sqlite-libs 3.54.1-r2, which clears the high CVE-2026-154739 and CVE-2026-154740 findings in 1.3.12. Its code is unchanged.

## [2.4.2] - 2026-12-24

Appwrite 2.8.2 and Console 1.2.518, with a rebuilt geo service.

### Security

- Appwrite 2.8.2 (`appVersion`), a security release. It fixes an upsert that could overwrite another user's document and its permissions on MariaDB, along with several smaller access and disclosure issues in databases, accounts, webhooks and builds. It uses the same migration as 2.8.0 and 2.8.1, so the migrate Job changes no data on an install already on 2.8, and it adds no environment variables. The [release notes](https://github.com/appwrite/appwrite/releases/tag/2.8.2) list every fix.
- `appwrite/geo` 0.3.17, rebuilt with glib 2.88.4-r1, busybox 1.37.0-r35 and sqlite-libs 3.54.1-r1, which clears the critical CVE-2026-58016 and the high CVE-2026-124747, CVE-2026-38754 and CVE-2026-119586 findings in 0.3.14. It also moves the service to utopia-php/fetch 1.
- Console 1.2.518-self-hosted, with domutils 4.1.2, es-toolkit 1.54.0, cross-spawn 7.1.2 and DOMPurify 3.5.2, for CVE-2026-145164, CVE-2026-145165, CVE-2026-144776, CVE-2026-137197 and CVE-2026-144292.

## [2.4.1] - 2026-12-18

Appwrite 2.8.1 and executor 1.3.12 on PHP 8.5.14, and rebuilt service images.

### Security

- Appwrite 2.8.1 (`appVersion`) and executor 1.3.12, both rebuilt on PHP 8.5.14, the [2026-12-17 PHP security release](https://www.php.net/archive/2026.php#2026-12-17-1) with 15 advisories. 2.8.1 also updates webonyx/graphql-php to 15.53.2, symfony/http-client to 7.4.27 and symfony/serializer to 8.1.15 for published advisories, among them GraphQL queries that exhaust memory or CPU during validation. It uses the same migration as 2.8.0, so the migrate Job changes no data on an install already on 2.8, and it adds no environment variables.
- `appwrite/browser` 0.3.23, `appwrite/embedding` 0.4.3, `appwrite/exiftool` 0.1.7 and `appwrite/postgres` 0.3.5, rebuilds with no code changes that pick up glibc 2.41-12+deb13u6, which clears the CVE-2026-136270 findings in 2.41-12+deb13u5. Postgres stays on PostgreSQL 18.
- `appwrite/autogravity` 0.0.14, rebuilt with glibc 2.36-9+deb12u15 and util-linux 2.38.1-5+deb12u4, which clears the CVE-2026-136270 and CVE-2026-53613 findings in 0.0.13.
- `appwrite/geo` 0.3.14, a rebuild with no code changes that picks up python3 3.14.11-r0, which clears the high CVE-2026-115791 findings in 3.14.10-r2.

## [2.4.0] - 2026-12-09

Appwrite 2.8.0, with its two Rust workers and the videos queue.

### Added

- Appwrite 2.8.0 (`appVersion`). It moves the `mails` and `executions` queues to two workers of their own, built as separate images (`appwrite/appwrite:<tag>-worker-mails` and `-worker-executions`), and the PHP worker no longer consumes them. The chart runs each as a Deployment of its own in every `workers.mode`, configured by `workers.queues.<queue>`; groups that list them leave them out, so existing `workers.groups` keep rendering. `image.digest` pins only the main image. An `image.tag` before 2.8.0 keeps both queues on the PHP worker and runs no `videos` worker.
- The `videos` queue (video transcoding), consumed by the combined worker, as `workers.queues.videos` in `separate` mode, and on its own in `grouped` mode unless a group lists it. Pods that mount `/storage` also mount `/storage/videos` on the shared volume and a per-pod `/storage/videos-tmp` emptyDir for ffmpeg.

### Changed

- Console 1.2.401-self-hosted and executor 1.3.10, the versions Appwrite 2.8.0 ships with.
- `workers.combined.maxCoroutines` defaults to 75 and `workers.queues.mails.maxCoroutines` to 6, following the queues Appwrite 2.8.0 runs in each worker.
- `files/env-defaults.yaml` regenerated from Appwrite 2.8.0: FCM push, the certificates provider, realtime boot timeout, storage cache, compute streaming, video and rendition retention settings, and `_APP_REVIEWS_AI_KEY` with `_APP_REVIEWS_AI_BASE_URL` in place of `_APP_REVIEWS_AI_GATEWAY_KEY`.

### Security

- `appwrite/geo` 0.3.13, a rebuild with no code changes that picks up sqlite-libs 3.54.1-r0, which clears the high CVE-2026-119373, CVE-2026-119374 and CVE-2026-119379 findings in 3.53.4-r0.

## [2.3.8] - 2026-12-07

ClickHouse 26.8.57, Docker 29.10.1-dind and redis_exporter v1.99.0.

### Security

- ClickHouse 26.8.57-alpine, the newest patch of the 26.8 LTS line, which clears the high CVE-2026-107494 and CVE-2026-124709 (OpenSSL) and CVE-2026-140044 (BusyBox) findings in 26.8.36. The chart stays on ClickHouse's LTS releases.

### Changed

- Docker 29.10.1-dind for the executor and redis_exporter v1.99.0-alpine. Trivy reports the same high findings in them as in 29.9.3-dind and v1.96.0-alpine.

## [2.3.7] - 2026-12-05

Appwrite 2.7.5.

### Security

- Appwrite 2.7.5 (`appVersion`), whose lock file updates symfony/serializer to 8.1.13 and clears the high CVE-2026-133761 finding in 8.1.11. It also updates twig/twig, spomky-labs/otphp, symfony/http-client and web-auth/webauthn-lib to patch releases for published advisories. It uses the same migration as 2.7.1–2.7.4, so the migrate Job changes no data on an install already on 2.7, and it adds no environment variables. Its other change, an orchestrator API key and volume allowlist, is for Docker Compose; the chart already gives the orchestrator its key.

## [2.3.6] - 2026-12-05

Appwrite 2.7.4, with patched browser, postgres, exiftool and embedding images.

### Security

- `appwrite/browser` 0.3.22, `appwrite/postgres` 0.3.4 and `appwrite/exiftool` 0.1.6, rebuilds that pick up Debian's libssl3t64 3.5.10-1~deb13u1, which clears the high CVE-2026-107494 and CVE-2026-124709 findings in openssl 3.5.9. Browser 0.3.21 also runs each Lighthouse report in its own process, so the server no longer grows with every report. Postgres stays on PostgreSQL 18.7.
- `appwrite/embedding` 0.4.2, which has the same libssl3t64 3.5.10-1~deb13u1 and clears CVE-2026-107494 and CVE-2026-124709 in the embedding image.

### Changed

- Embedding 0.4 rejects a text over the model's token limit with a 400 instead of silently truncating it. The cap is 2048 tokens by default (`EMBEDDING_MAX_TOKENS`). With Appwrite 2.7.4, a batch that contains such a text returns an error for every text in that batch, so split long texts before embedding them. Embedding is disabled by default.

## [2.3.5] - 2026-12-02

Appwrite 2.7.4, with patched browser, executor and geo images.

### Security

- `appwrite/browser` 0.3.20, which updates ws to 7.5.14 and 8.23.0 and clears the high CVE-2026-140009 finding in ws 8.22.2.
- `openruntimes/executor` 1.3.9 and `appwrite/geo` 0.3.12, rebuilds with no code changes that pick up openssl 3.5.10-r0, which clears the high CVE-2026-107494 and CVE-2026-124709 findings in openssl 3.5.9. Geo 0.3.12 also has busybox 1.37.0-r32.

## [2.3.4] - 2026-12-01

Appwrite 2.7.4, with a patched browser image.

### Security

- `appwrite/browser` 0.3.19, which overrides basic-ftp to 6.2.6 and clears the high CVE-2026-102990 finding (quadratic-time CPU use when parsing FTP directory listings) in basic-ftp 5.3.1. It also brings the 0.3.17 and 0.3.18 fixes: the server stays up when Chromium closes during a Lighthouse report, and the report fails instead of hanging.

## [2.3.3] - 2026-12-01

Appwrite 2.7.4, with patched images.

### Security

- `appwrite/postgres` 0.3.3, `appwrite/browser` 0.3.16, `appwrite/exiftool` 0.1.5 and `appwrite/embedding` 0.3.4, each rebuilt with zstd 1.5.7+dfsg-1+deb13u1, which clears the high CVE-2026-124851 finding in all four images. Embedding 0.3.4 rebuilds 0.3.3 without code changes and stays on the 0.3 line that Appwrite 2.7 uses. Browser 0.3.16 also restarts Chromium when the container goes over its memory budget, where it used to close only the newest capture. The Console image (`appwrite/new`) keeps 1.2.181, the version Appwrite 2.7.4 ships with, so its zstd finding stays until Appwrite moves to a newer Console.
- `prometheuscommunity/postgres-exporter` v0.21.1 (the optional PostgreSQL metrics sidecar), built with Go 1.27 and current `golang.org/x/net`, `x/text` and `x/crypto`, which clears the 21 high Go standard-library and module findings in v0.20.1. v0.21 wraps counters above 2^53, so the first scrape after the upgrade can show one false `rate()` spike on very large counters, and it logs a deprecation warning for the `DATA_SOURCE_URI` variable the chart sets; that variable keeps working until v0.22.
- `chrislusf/seaweedfs` 4.56 (the built-in S3 storage), built with `golang.org/x/net` 0.62.0, which clears the high CVE-2026-78661 finding in 4.52.
- `openruntimes/executor` 1.3.8 and `appwrite/geo` 0.3.11, rebuilt with libxml2 2.13.9-r2 and 2.13.9-r5, which clears the 13 high libxml2 findings in executor 1.3.7 and geo 0.3.10. Neither release changes code: executor 1.3.8 only updates its CI actions, and geo 0.3.11 only updates its Composer base image.
- `appwrite/autogravity` 0.0.13, rebuilt with libpam 1.5.2-6+deb12u3, zlib1g 1:1.2.13.dfsg-1+deb12u1 and libzstd1 1.5.4+dfsg2-5+deb12u1, which clears the 6 high findings for CVE-2025-6020, CVE-2026-85091 and CVE-2026-124851 in 0.0.12. It ships the same ONNX Runtime 1.23.2 library as 0.0.12, now downloaded from Microsoft's NuGet package because the GitHub release archives are gone.

## [2.3.2] - 2026-11-26

Appwrite 2.7.4.

### Fixed

- Appwrite 2.7.4 (`appVersion`), rebuilt on PHP 8.5.13 (`appwrite/base` 2.2.13), which fixes an OPcache bug that could make a worker reject every `DateTime` value (`must be of type DateTime, DateTime given`) until it restarted. It uses the same migration as 2.7.1–2.7.3, so the migrate Job changes no data on an install already on 2.7, and it adds no environment variables. The chart already ships `openruntimes/executor` 1.3.7, which 2.7.4 moves to.

## [2.3.1] - 2026-11-24

Appwrite 2.7.3.

### Security

- `appwrite/exiftool` 0.1.4 and `appwrite/postgres` 0.3.2, rebuilt with krb5 1.21.3-5+deb13u2, which clears both images' 14 high Kerberos findings. Postgres 0.3.2 also updates the MariaDB client and clears its high finding. The database stays on PostgreSQL 18: 0.3.x only adds PostgreSQL 19 images under their own tags.
- `appwrite/geo` 0.3.10, rebuilt with a patched libxml2, which clears the image's high finding.
- `openruntimes/executor` 1.3.7, which upgrades the image's distro packages in its final stage and moves to PHP 8.5.13 (`appwrite/utopia-base` 2.1.9). It also brings 1.3.5 and 1.3.6: the internal Basic auth goes only to the static runtime, and a crashed runtime's output is reported instead of waiting for the startup timeout.

## [2.3.0] - 2026-11-18

Appwrite 2.7.3.

### Added

- `compute.executor.maintenanceInterval` sets how often the executor's
  maintenance pass removes idle runtimes (`OPR_EXECUTOR_MAINTENANCE_INTERVAL`,
  3600 seconds by default, as before), so a lower interval frees their memory
  sooner.

### Changed

- With `networkPolicy.enabled`, the entry points get one policy per port
  number instead of one policy for the named port `http`: `<fullname>-edge`
  now selects the API and realtime on port 8080, and the new
  `<fullname>-edge-console` selects the console on port 3000. The same traffic
  is admitted as before. This works around
  [cloudnativelabs/kube-router#2226](https://github.com/cloudnativelabs/kube-router/issues/2226),
  reported against the NetworkPolicy controller k3s ships: a policy that
  admits a named port with two numbers can briefly reject new connections.

### Security

- Appwrite 2.7.3 (`appVersion`), rebuilt on `appwrite/base` 2.2.12, which updates libpq to 18.7 and clears the Appwrite image's high PostgreSQL findings.

## [2.2.0] - 2026-11-16

Appwrite 2.7.2. Upgrading from 2.1.0: see
[docs/upgrading.md](docs/upgrading.md#to-220).

### Security

- `appwrite/geo` 0.3.9, which updates libpq to 18.7 and clears the image's high PostgreSQL findings.
- `openruntimes/executor` 1.3.4 and `appwrite/geo` 0.3.8, rebuilt on base images with patched git, which clear both images' high findings.
- Console 1.2.176-self-hosted, `appwrite/embedding` 0.3.3, `appwrite/exiftool` 0.1.2 and `appwrite/autogravity` 0.0.12, rebuilt with patched Debian packages (and, for Autogravity, a patched Go), which clear the open critical and high findings in all four images.
- ClickHouse 26.8.36, the newest patch of the 26.8 LTS line, which updates musl, zlib and OpenSSL and clears the image's high findings.
- `appwrite/geo` 0.3.7, which updates `symfony/http-client` to 7.4.23 and clears the image's last high finding.
- `appwrite/postgres` 0.2.1, `appwrite/browser` 0.3.13 and `openruntimes/executor` 1.3.3, rebuilt with patched packages, which clear all of the database and executor images' critical and high findings and all but one of the browser's. 0.2.1 adds pg_cron and preloads it with pg_stat_statements on new data directories.
- `appwrite/embedding` 0.3.2, which clears the image's critical findings and
  most of its high ones. Models now load on the first request and unload after
  five idle minutes, so the pod's idle memory drops.
- Geo listens on 8080 (`GEO_PORT`) and no longer lowers the pod's unprivileged port range.
- The nightly manifest scan ignores the executor's, the orchestrator Role's and the env ConfigMap's by-design findings, each scoped to that resource.
- The orchestrator's jobs service and job sidecar 5.1.0, the major version on
  Appwrite's main branch, which clear both images' critical and high findings.
  5.x gives build pods their own user namespace by default; the chart keeps
  them in the node's (`compute.builds.hostUsers`), as before.
- `appwrite/geo` 0.3.6, Docker 29.9.3-dind and Console 1.2.138-self-hosted, the
  Console tag on Appwrite's main branch, which clear the critical findings in all
  three images and most of the high ones in the first two. The Console image now
  patches Brotli for CVE-2026-111497.
- `openruntimes/executor` 1.3.2 and `appwrite/browser` 0.3.12, ahead of the tags in
  Appwrite 2.6.2's `docker-compose.yml`, which clear most of both images' critical
  and high findings.
- `appwrite/geo` 0.3.5, which moves from `appwrite/base` 1.1.1 to 2.2.9 and clears
  most of the image's critical and high findings.
- Appwrite 2.6.2, a security release: its base image patches Brotli for
  CVE-2026-111497, and it tightens API keys, realtime, GraphQL, storage,
  VCS and outbound requests ([release notes](https://github.com/appwrite/appwrite/releases/tag/2.6.2)).
  No schema change: the data migration is 2.6.1's.
- Update the Console image to 1.2.108-self-hosted, the one Appwrite 2.6.2
  ships, which patches DOMPurify to 3.4.17 for GHSA-cg2g-xh64-v4q7 and
  GHSA-mrv2-3pqr-j5jr.
- Update the images whose base layers the nightly Trivy scan flags to their
  newest patch releases: Redis 7.4.12-alpine, redis_exporter v1.96.0-alpine,
  SeaweedFS 4.52 and Docker 29.9.2-dind. SeaweedFS 4.52 also patches
  go-jose to 4.1.6 for CVE-2026-116587.

### Changed

- Appwrite 2.7.2 (`appVersion`), with Console 1.2.181-self-hosted. Adds the `alerts` queue (8 coroutines) in `separate` and `grouped` worker modes and the alerts scheduler in `separate` scheduler mode; the combined worker's coroutine budget goes to 83 and `screenshots` to 4, matching Appwrite. The env defaults gain 2.7's variables (realtime limits, alerts, APNs and Functions domain fallback). The migration hook runs 2.7's V25 migration on upgrade.
- The built-in ClickHouse's `init.sh` resets `table_readonly`, which ClickHouse 26.7 and later set on the system log tables they replace, before giving those tables a TTL. Without it the pod fails to start after the upgrade to 26.8, which also needs AVX2 on x86 nodes.
- The browser 0.3.8 and ExifTool 0.1.1 images, as in Appwrite 2.6.2's
  `docker-compose.yml`.
- `_APP_MEMORY_LIMIT`, new in Appwrite 2.6.2, sets the PHP memory limit of
  every Appwrite process (512M, as before). Raise it, with realtime's memory
  limit, for a realtime that holds thousands of connections ([production.md](docs/production.md#capacity)).
- Project SMTP, messaging SMTP providers and migration sources on a private
  or reserved address need it in `_APP_ALLOWED_INTERNAL_ADDRESSES` from
  Appwrite 2.6.2 on ([networking.md](docs/networking.md#requests-to-private-addresses)).
  The chart's own `smtp` settings aren't affected.
- The console offers Entire as a Git provider ([integrations.md](docs/integrations.md#entire)).
- CI upgrades from the published chart 2.1.0 with default values.

### Added

- The render fails when `compute.secrets.orchestratorSecret` is Appwrite's
  placeholder `your-secret-key`, which Appwrite 2.6.2 refuses for job
  callbacks, unless `compute.secrets.existingSecret` supplies the secret
  instead. An empty value, the default, still generates a random secret.

### Fixed

- The weekly upstream drift check installs PHP, which the gcrunner image
  lacks: it found Appwrite 2.6.2 but failed before opening an issue.
- `make update-images` writes quoted tags such as SeaweedFS's `"4.48"`
  (it reported the bump but left the file unchanged) and runs on macOS's
  bash 3.2, where an anonymous registry pull failed on an unbound variable.
- The `artifacthub.io/images` annotation names the built-in datastores'
  images after their component (`database`, `redis`, `clickhouse`, `s3`,
  `database-exporter`, `redis-exporter`) instead of `builtin` and
  `builtin-exporter`. The nightly Trivy scan uploads under these names, so
  the six images overwrote each other's results and alerts flapped between
  fixed and reopened every night.

## [2.1.0] - 2026-10-22

Appwrite 2.6.1. Upgrading from 2.0.0: see
[docs/upgrading.md](docs/upgrading.md#to-210).

### Changed

- Appwrite 2.6.1, with console 1.2.97 and the orchestrator's jobs service
  and job sidecar 2.2.4. The console shows the Appwrite version
  (`VITE_APPWRITE_VERSION`).
- The browser is on by default (`browser.enabled`), since Sites are: it
  renders their preview screenshots. Without it, every site deployment logs
  "Screenshot capturing failed" and the console shows no preview.
- The API's startup probe waits for the marker Appwrite 2.6 writes once it
  has created its core schema, so no traffic reaches a pod that would answer
  500 until then.
- The built-in PostgreSQL gets a 1Gi `/dev/shm`, up from 256Mi, as in
  Appwrite's Docker install.
- The combined worker sizes its pools for 79 coroutines, up from 78, for the
  new `maintenance` queue.
- CI upgrades from the published chart 2.0.0 with default values.

### Added

- ExifTool, on by default (`exiftool.enabled`), which removes location,
  camera and capture-time metadata from images uploaded to buckets with
  *Image metadata* stripping on ([optional-components.md](docs/optional-components.md#exiftool)).
- The `maintenance` queue, which cleans up projects nobody used in the last
  30 days: consumed by the combined worker, by `worker-maintenance` in
  `separate` mode, and in `grouped` mode by the group that lists it, or a
  `worker-maintenance` Deployment of its own when none does. With
  `tasks.scheduler.mode: separate`, a `scheduler-maintenance` task schedules
  it ([architecture.md](docs/architecture.md#worker-topologies)).
- `storage.s3.external.pathStyle` (`_APP_STORAGE_S3_PATH_STYLE`), for
  endpoints Appwrite 2.6 can't tell are bucket addresses, such as a custom
  domain ([storage.md](docs/storage.md#your-own-s3-store)). The built-in
  store always uses path-style requests.
- Setup notes for Entire, the Git provider Appwrite 2.6 adds
  ([integrations.md](docs/integrations.md#entire)).
- Troubleshooting for site deployments whose screenshot fails.

## [2.0.0] - 2026-10-14

Appwrite 2.5.0, with Functions and Sites on by default. Upgrading from 1.0.0:
see [docs/upgrading.md](docs/upgrading.md#to-200).

### Changed

- Functions and Sites are on by default: `compute.enabled` and
  `compute.executor.privileged` default to `true`, so a plain install runs
  the executor as a privileged pod in a namespace of its own. Set
  `compute.enabled: false` on clusters that forbid privileged pods.
- Files are stored in object storage by default: `storage.device` defaults
  to `s3`, served by the built-in SeaweedFS. To keep 1.0.0's behaviour, set
  `storage.device: local` and `compute.enabled: false`.
- Appwrite 2.5.0, with console 1.2.74, executor 1.1.2, browser 0.3.6 and
  geo 0.3.2, and the new trusted-proxy, internal-address and DNS settings in
  the environment defaults ([networking.md](docs/networking.md#tls-and-forcehttps)).
- External S3 settings move to `storage.s3.external.endpoint` and
  `storage.s3.external.region`, with `storage.s3.mode: external`. Setting
  the old keys fails with where they went.
- ClickHouse drops its per-second metric, trace and text logs and gives
  tables left behind by a config change a TTL, as Appwrite 2.4.0 does.
- CI upgrades from the published chart 1.0.0 with default values.

### Added

- Built-in object storage: SeaweedFS as a single-replica StatefulSet
  (`storage.s3.mode: builtin`), with generated keys, the bucket created on
  start, and a NetworkPolicy that admits only Appwrite, the orchestrator,
  builds and the executor ([storage.md](docs/storage.md#built-in-object-storage)).
- Troubleshooting for deployments that fail with an internal error while
  Functions and Sites are off.

### Removed

- The assistant: Appwrite removed it in 2.4.0. Setting `assistant.*` fails
  with that message.

### Fixed

- Site screenshots: the browser gets the API Service in `ALLOWED_HOSTS`, as
  browser 0.3.5 and later require for private addresses.
- `make env-defaults` works with Appwrite 2.4.0 and later, and no longer
  leaves an error message in `files/env-defaults.yaml` when it fails.

## [1.0.0] - 2026-10-13

First release of the chart, for Appwrite 2.3.0.

### Added

- The API, console, realtime, workers (combined, separate or grouped),
  schedulers, maintenance and interval tasks, and geo, all passing the
  `restricted` Pod Security Standard.
- Built-in single-replica PostgreSQL, Redis and ClickHouse, or external
  services (PostgreSQL, MariaDB, MySQL, MongoDB; Redis; ClickHouse over HTTP
  or TLS). Each backing service (`database`, `redis`, `clickhouse`,
  `storage`, `smtp`, `documentsDb`, `vectorsDb`) has a `mode` switch, and
  every credential takes the same `{value, secretName, secretKey}` shape.
- Storage on a volume or in S3-compatible object storage.
- Opt-in Functions and Sites in the cluster: builds run as Kubernetes Jobs
  through the open-runtimes orchestrator, in their own `baseline` namespace;
  executions run on the open-runtimes executor on Docker-in-Docker, a
  privileged pod you accept with `compute.executor.privileged` (or Sysbox
  through `runtimeClassName`), in its own namespace behind NetworkPolicies.
- Ingress and Gateway API HTTPRoutes for the API, console, realtime,
  function and site previews, and custom domains.
- Optional browser, assistant, autogravity, embedding and MQTT components.
- PodDisruptionBudgets and topology spread by default; opt-in
  NetworkPolicies, HorizontalPodAutoscalers, and metrics for the built-in
  datastores (exporters, ServiceMonitors and a PrometheusRule).
- Credentials generated once and kept across upgrades and uninstalls, with
  guards against changing the encryption key or regenerating datastore
  passwords. Pods restart when a Secret value they read changes.
- Data migrations on upgrade, a downgrade guard, and a guard against an
  `image.tag` of another Appwrite major version.
- The same extension keys on every component, the built-in datastores
  included (`extraEnv`, `extraVolumes`, `extraVolumeMounts`,
  `extraInitContainers`, `extraContainers`), pod-wide `defaults`, and
  `extraObjects` for your own manifests.
- `values.schema.json`, `helm test` pods, documentation from getting started
  to backups, GitOps and troubleshooting, and example values files for local,
  production, external services, AWS, GCP, Azure, and Functions and Sites
  installs.
