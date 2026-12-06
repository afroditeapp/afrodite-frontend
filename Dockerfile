ARG RUST_VERSION=1
FROM rust:${RUST_VERSION}-slim-trixie

ARG RUST_VERSION
ENV RUSTUP_TOOLCHAIN=${RUST_VERSION}
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl git make pkg-config libssl-dev unzip xz-utils && \
    rm -rf /var/lib/apt/lists/* && rustup target add wasm32-unknown-unknown
RUN --mount=type=cache,target=/usr/local/cargo/registry \
    cargo install --locked --version 0.15.0 --root /usr/local wasm-pack

ARG DEV_UID=1000
ARG DEV_GID=1000
RUN install -d -o "$DEV_UID" -g "$DEV_GID" /opt/flutter /home/dev /cache
USER ${DEV_UID}:${DEV_GID}
ENV HOME=/home/dev \
    FLUTTER_SUPPRESS_ANALYTICS=true \
    PATH=/opt/flutter/bin:${PATH}

ARG FLUTTER_VERSION
RUN git clone --depth 1 --branch "$FLUTTER_VERSION" https://github.com/flutter/flutter.git /opt/flutter && \
    flutter --no-version-check precache --web

ENV PUB_CACHE=/cache/pub \
    CARGO_HOME=/cache/cargo \
    XDG_CACHE_HOME=/cache \
    CARGO_TARGET_DIR=/workspace/packages/native_utils_ffi/rust_utils/target/docker-dev
WORKDIR /workspace
CMD ["make", "run-web-dev", "WEB_HOSTNAME=0.0.0.0"]
