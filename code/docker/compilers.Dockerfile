# Pinned compilers and tools for every listing in the book.
# The same file makes the x86-64 image and the Arm64 image.
FROM rust:1.100.1-slim-trixie@sha256:bdf548b9314415469f081d13981d641e7720fb716ca288af2006993cdf8fd819 AS rust
FROM golang:1.26.12-trixie@sha256:b2c8c53becd3d01a624909c470eb30447fd04bbdd6785b24dfc6ec9842f73045 AS go
# LLDB 23.1.8 was built for this version of Python.
FROM python:3.14-slim-trixie@sha256:6d1ef73b35eb9aa9e2e268517bc82e2e8ec7a74dbac397b46c70b020331084d0 AS python

FROM gcc:16.2.0-trixie@sha256:e2338072078aed0635b9e06de17d9fe2692adbd6d86515523e9f7cb635dc2e34 AS fetch
ARG TARGETARCH
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends zstd >/dev/null
RUN set -eu; \
    case "$TARGETARCH" in \
      amd64) a=x86_64;  s=3581863e3cbcfd0fce0efc682ce7e9e93da96668a977791d356a26d2a7e9b17a ;; \
      arm64) a=aarch64; s=a1546d5646eb184437918d6635ca6b762a0e889eac09cef720ee7a1ed3fe7795 ;; \
    esac; \
    curl -fsSL --retry 5 -o /tmp/zig.tar.xz "https://ziglang.org/download/0.17.1/zig-$a-linux-0.17.1.tar.xz"; \
    echo "$s  /tmp/zig.tar.xz" | sha256sum -c -; \
    mkdir /zig; tar -xJf /tmp/zig.tar.xz -C /zig --strip-components=1; rm /tmp/zig.tar.xz
RUN set -eu; \
    case "$TARGETARCH" in \
      amd64) a=X64;   s=d14d3b1a4aa77813d489e79ea27c9dd8f9d560f6be416ece307dffaf8e3a4c0b ;; \
      arm64) a=ARM64; s=788ba56506544d98bb5a29e59ac1c80055d879faeb5b1c6c74c199a39ad68f38 ;; \
    esac; \
    d="LLVM-23.1.8-Linux-$a"; \
    curl -fsSL --retry 5 -o /tmp/llvm.tar.zst \
      "https://github.com/llvm/llvm-project/releases/download/llvmorg-23.1.8/$d.tar.zst"; \
    echo "$s  /tmp/llvm.tar.zst" | sha256sum -c -; \
    mkdir /llvm; \
    zstd -dc --long=31 /tmp/llvm.tar.zst | tar -x -C /llvm --strip-components=1 --wildcards \
      "$d/bin/clang" "$d/bin/clang++" "$d/bin/clang-23" "$d/bin/opt" "$d/bin/llc" "$d/bin/llvm-dis" \
      "$d/bin/llvm-mca" "$d/bin/lld" "$d/bin/ld.lld" "$d/bin/llvm-profdata" "$d/bin/llvm-symbolizer" \
      "$d/bin/llvm-bolt" "$d/lib/libbolt_rt*" "$d/bin/lldb" "$d/bin/lldb-server" "$d/lib/liblldb.so*" "$d/lib/python*" \
      "$d/lib/clang/23/include/*" "$d/lib/clang/23/lib/*"; \
    rm /tmp/llvm.tar.zst

FROM gcc:16.2.0-trixie@sha256:e2338072078aed0635b9e06de17d9fe2692adbd6d86515523e9f7cb635dc2e34
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends \
      dwarves gdb libbenchmark-dev linux-perf python3 valgrind >/dev/null \
    && rm -rf /var/lib/apt/lists/*
COPY --from=fetch /llvm /opt/llvm
COPY --from=fetch /zig /opt/zig
COPY --from=python /usr/local/lib/libpython3.14.so.1.0 /usr/local/lib/
COPY --from=python /usr/local/lib/python3.14 /usr/local/lib/python3.14
COPY --from=rust /usr/local/rustup /usr/local/rustup
COPY --from=rust /usr/local/cargo /usr/local/cargo
COPY --from=go /usr/local/go /usr/local/go
RUN ldconfig
ENV RUSTUP_HOME=/usr/local/rustup CARGO_HOME=/usr/local/cargo GOTOOLCHAIN=local \
    GOFLAGS=-buildvcs=false PYTHONDONTWRITEBYTECODE=1 \
    PATH=/opt/llvm/bin:/opt/zig:/usr/local/cargo/bin:/usr/local/go/bin:/usr/local/bin:/usr/bin:/bin
WORKDIR /code
