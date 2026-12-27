FROM ubuntu:24.04

SHELL ["/bin/bash", "-euo", "pipefail", "-c"]

ARG EMSDK_VERSION=7.0.1

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        cmake \
        curl \
        git \
        ninja-build \
        python3 \
        xz-utils \
        bzip2 \
    && rm -rf /var/lib/apt/lists/* \
    && git config --global --add safe.directory '*'

RUN git clone --depth 1 https://github.com/emscripten-core/emsdk.git /opt/emsdk \
    && /opt/emsdk/emsdk install "${EMSDK_VERSION}" \
    && /opt/emsdk/emsdk activate "${EMSDK_VERSION}"

COPY port/packaging/versions.sh /tmp/deps-src/port/packaging/versions.sh
COPY port/packaging/fetch.sh /tmp/deps-src/port/packaging/fetch.sh
COPY port/web/deps.sh /tmp/deps-src/port/web/deps.sh
COPY port/3rdParty/libbink/LICENSE /tmp/deps-src/port/3rdParty/libbink/LICENSE

RUN sed -i 's/\r$//' \
        /tmp/deps-src/port/packaging/versions.sh \
        /tmp/deps-src/port/packaging/fetch.sh \
        /tmp/deps-src/port/web/deps.sh \
    && source /opt/emsdk/emsdk_env.sh \
    && sh /tmp/deps-src/port/web/deps.sh /tmp/web-dl /opt/reg2-web/prefix /tmp/web-b \
    && rm -rf /tmp/deps-src /tmp/web-dl /tmp/web-b

COPY port/web/docker-build.sh /usr/local/bin/reg2-web-build
RUN sed -i 's/\r$//' /usr/local/bin/reg2-web-build \
    && chmod +x /usr/local/bin/reg2-web-build

WORKDIR /src
ENTRYPOINT ["/usr/local/bin/reg2-web-build"]
