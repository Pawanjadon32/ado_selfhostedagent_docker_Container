FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        curl \
        wget \
        unzip \
        git \
        jq \
        zip \
        tar \
        ca-certificates \
        gnupg \
        lsb-release \
        software-properties-common \
        openjdk-17-jdk \
        python3 \
        python3-pip \
        docker.io && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["bash"]