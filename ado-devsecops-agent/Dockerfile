FROM ado-agent-base:v1

LABEL maintainer="Pawan Kumar"
LABEL description="Enterprise Azure DevOps Self Hosted DevSecOps Agent"

#-------------------------------------------------------
# Versions
#-------------------------------------------------------

ARG AZP_AGENT_VERSION=4.264.0
ARG MAVEN_VERSION=3.9.11
ARG GITLEAKS_VERSION=8.28.0
ARG SONAR_SCANNER_VERSION=7.2.0.5079
ARG TRIVY_VERSION=0.64.1
ARG JFROG_CLI_VERSION=2.78.10

ENV MAVEN_HOME=/opt/maven
ENV SONAR_SCANNER_HOME=/opt/sonar-scanner

ENV PATH=$PATH:/opt/maven/bin:/opt/sonar-scanner/bin

WORKDIR /azp

#-------------------------------------------------------
# Azure DevOps Agent
#-------------------------------------------------------

RUN mkdir -p /azp/agent && \
    cd /azp/agent && \
    curl -fsSL https://download.agent.dev.azure.com/agent/${AZP_AGENT_VERSION}/vsts-agent-linux-x64-${AZP_AGENT_VERSION}.tar.gz -o agent.tar.gz && \
    tar -xzf agent.tar.gz && \
    rm agent.tar.gz

#-------------------------------------------------------
# Maven
#-------------------------------------------------------

ARG MAVEN_VERSION=3.9.10

RUN curl -fsSL https://archive.apache.org/dist/maven/maven-3/${MAVEN_VERSION}/binaries/apache-maven-${MAVEN_VERSION}-bin.tar.gz -o maven.tar.gz && \
    tar -xzf maven.tar.gz -C /opt && \
    mv /opt/apache-maven-${MAVEN_VERSION} /opt/maven && \
    rm -f maven.tar.gz

#-------------------------------------------------------
# Gitleaks
#-------------------------------------------------------

RUN curl -fsSL https://github.com/gitleaks/gitleaks/releases/download/v${GITLEAKS_VERSION}/gitleaks_${GITLEAKS_VERSION}_linux_x64.tar.gz -o gitleaks.tar.gz && \
    tar -xzf gitleaks.tar.gz && \
    mv gitleaks /usr/local/bin/ && \
    chmod +x /usr/local/bin/gitleaks && \
    rm -f gitleaks.tar.gz LICENSE README.md

#-------------------------------------------------------
# Install Trivy
#-------------------------------------------------------

RUN apt-get update && \
    apt-get install -y wget gnupg lsb-release && \
    wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor -o /usr/share/keyrings/trivy.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" > /etc/apt/sources.list.d/trivy.list && \
    apt-get update && \
    apt-get install -y trivy && \
    rm -rf /var/lib/apt/lists/*

#-------------------------------------------------------
# JFrog CLI
#-------------------------------------------------------

RUN curl -fL https://install-cli.jfrog.io | sh

#-------------------------------------------------------
# Create non-root user
#-------------------------------------------------------

RUN useradd -m -d /home/azp -s /bin/bash azp && \
    chown -R azp:azp /azp

COPY start.sh /azp/start.sh

RUN chmod +x /azp/start.sh

USER azp

ENTRYPOINT ["/azp/start.sh"]
