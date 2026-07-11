FROM ado-agent-base:v1

LABEL maintainer="Pawan Kumar"

# Azure DevOps Agent Version
ARG AZP_AGENT_VERSION=4.264.0
ENV AZP_AGENT_VERSION=${AZP_AGENT_VERSION}

# Create working directory
WORKDIR /azp

# Download Azure DevOps Agent
RUN mkdir -p /azp/agent && \
    cd /azp/agent && \
    curl -fsSL "https://download.agent.dev.azure.com/agent/${AZP_AGENT_VERSION}/vsts-agent-linux-x64-${AZP_AGENT_VERSION}.tar.gz" -o agent.tar.gz && \
    tar -xzf agent.tar.gz && \
    rm -f agent.tar.gz

# Create non-root user
RUN useradd -m -d /home/azp -s /bin/bash azp

# Copy startup script
COPY start.sh /azp/start.sh

# Set permissions
RUN chmod +x /azp/start.sh && \
    chown -R azp:azp /azp

# Run container as non-root user
USER azp

ENTRYPOINT ["/azp/start.sh"]