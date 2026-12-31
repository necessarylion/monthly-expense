# syntax=docker/dockerfile:1.7
#
# The app image: the React SPA and the Dox API (apps/api-dox) in one.
# Settings come from env at run time: see apps/api-dox/.env.example.

ARG BUN_VERSION=1.4
ARG DART_VERSION=3.14
ARG DARTC_VERSION=v0.9.5

FROM oven/bun:${BUN_VERSION}-debian AS web-builder

WORKDIR /app/web
COPY apps/web/package.json apps/web/bun.lock* ./
RUN bun install --frozen-lockfile

COPY apps/web/ ./
RUN bun run build


FROM dart:${DART_VERSION} AS api-builder
ARG DARTC_VERSION

# The dartc archive is .tar.xz. The script checks its SHA-256.
RUN apt-get update && apt-get install -y --no-install-recommends curl xz-utils \
  && curl -fsSL https://raw.githubusercontent.com/medz/dartc/main/install.sh \
     | sh -s -- "${DARTC_VERSION}"
ENV PATH="/root/.dartc/bin:${PATH}"

WORKDIR /app/api
COPY apps/api-dox/pubspec.* ./
RUN dart pub get

COPY apps/api-dox/ ./
# build_runner needs the Dart SDK. dartc (https://github.com/medz/dartc)
# compiles the server. Its build hooks download from GitHub, which
# sometimes answers 504: try 3 times.
RUN dart pub get --offline \
  && dart run build_runner build --delete-conflicting-outputs \
  && for i in 1 2 3; do \
       dartc build bin/server.dart -o build/bin/server && break; \
       [ "$i" = 3 ] && exit 1; \
       echo "dartc build failed, retry $i in 15s"; sleep 15; \
     done

# /tmp: big uploads are streamed to a temp file. storage: the file cache.
# build/bin holds the server and its lib/ folder; they stay together.
RUN mkdir -p /out/app/storage /out/tmp \
  && chmod 1777 /out/tmp \
  && cp -r build/bin /out/app/ \
  && chown -R 1000:1000 /out/app/storage

# The dartc binary stops a thread with pthread_exit, and glibc loads
# libgcc_s.so.1 for that. /runtime/ of the Dart image does not have it:
# without it the server aborts ("libgcc_s.so.1 must be installed").
RUN lib="$(ldconfig -p | awk '/libgcc_s\.so\.1/ {print $NF; exit}')" \
  && test -n "$lib" \
  && mkdir -p "/out$(dirname "$lib")" \
  && cp -L "$lib" "/out$lib"

# curl, wget and /bin/sh for the health check of the host (like Coolify).
# Which tool Coolify uses depends on its version, so both are here.
# The final image is `FROM scratch`, so their shared libraries (from `ldd`)
# are copied too.
RUN apt-get update && apt-get install -y --no-install-recommends curl wget \
  && mkdir -p /out/usr/bin /out/bin \
  && cp -L /bin/sh /out/bin/sh \
  && for tool in curl wget; do \
       cp "$(command -v $tool)" /out/usr/bin/$tool; \
       for lib in $(ldd "$(command -v $tool)" | awk '$3 ~ /^\// {print $3}'); do \
         dir="/out$(realpath "$(dirname "$lib")")"; \
         mkdir -p "$dir" && cp -L "$lib" "$dir/$(basename "$lib")"; \
       done; \
     done


# /runtime/ of the Dart image has glibc and the CA certificates.
FROM scratch

COPY --from=api-builder /runtime/ /
COPY --from=api-builder /out/ /
COPY --from=web-builder /app/web/dist /app/public

WORKDIR /app
EXPOSE 3333
USER 1000:1000
CMD ["/app/bin/server"]
