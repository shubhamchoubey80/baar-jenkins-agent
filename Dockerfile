FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# System dependencies
RUN apt-get update && apt-get install -y \
    openjdk-21-jdk \
    maven \
    curl \
    wget \
    git \
    unzip \
    zip \
    ca-certificates \
    libicu-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Node.js 22
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get install -y nodejs

# Enable Corepack and pnpm
RUN corepack enable && \
    corepack prepare pnpm@11.1.1 --activate

ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64
ENV PATH="${JAVA_HOME}/bin:${PATH}"

WORKDIR /workspace

CMD ["sleep", "infinity"]