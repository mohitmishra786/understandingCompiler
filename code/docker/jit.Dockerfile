# Compilers that work while the program runs. They are apart from the image of
# the other compilers, since only a few examples need them.
FROM eclipse-temurin:25.0.5.1_2-jdk-noble@sha256:4b8048a40721206a8880e8cd3a6a699fb3d94be4afb5c8ff587bbd8b303149a1 AS java
FROM node:26.15.1-trixie-slim@sha256:a74d637856659a6f5bb7e8e815a0c9c0be1901711ae0d0279c1e8a53e8d0c27e AS node

FROM mcr.microsoft.com/dotnet/sdk:11.0.101@sha256:d50f6bd1a60bcc7a16eb0ea542e5663a7ddba5308a35f106c53e5c4465873831
RUN apt-get update -qq && apt-get install -y -qq --no-install-recommends make python3 >/dev/null \
    && rm -rf /var/lib/apt/lists/*
COPY --from=java /opt/java/openjdk /opt/java
COPY --from=node /usr/local/bin/node /usr/local/bin/node
ENV DOTNET_CLI_TELEMETRY_OPTOUT=1 DOTNET_NOLOGO=1 DOTNET_CLI_HOME=/tmp/dotnet \
    PYTHONDONTWRITEBYTECODE=1 BOOK_IMAGE=jit JAVA_HOME=/opt/java PATH=/opt/java/bin:$PATH
WORKDIR /code
