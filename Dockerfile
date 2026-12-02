
# Use Jenkins inbound agent with Java 21
FROM jenkins/inbound-agent:jdk21

USER root

ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies and ICU
RUN apt-get update && apt-get install -y \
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

# Install Node.js 22
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && \
    apt-get update && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Enable Corepack and install pnpm
RUN corepack enable && \
    corepack prepare pnpm@11.1.1 --activate

# Verify dependencies during image build
RUN java -version && \
    mvn -version && \
    node -v && \
    pnpm -v && \
    ldconfig -p | grep libicu

# Return to Jenkins user
USER jenkins

WORKDIR /home/jenkins/agent
