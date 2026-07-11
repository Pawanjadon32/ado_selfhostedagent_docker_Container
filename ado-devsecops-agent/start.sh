#!/bin/bash
set -e

cleanup() {
    echo "Removing Azure DevOps Agent..."

    if [ -f ./config.sh ]; then
        ./config.sh remove \
            --unattended \
            --auth pat \
            --token "${AZP_TOKEN}" || true
    fi
}

trap 'cleanup; exit 0' EXIT
trap 'cleanup; exit 130' INT
trap 'cleanup; exit 143' TERM

# Validate required variables

if [ -z "${AZP_URL}" ]; then
    echo "AZP_URL is required."
    exit 1
fi

if [ -z "${AZP_TOKEN}" ]; then
    echo "AZP_TOKEN is required."
    exit 1
fi

if [ -z "${AZP_POOL}" ]; then
    echo "AZP_POOL is required."
    exit 1
fi

if [ -z "${AZP_AGENT_NAME}" ]; then
    AZP_AGENT_NAME=$(hostname)
fi

cd /azp/agent

echo "Configuring Azure DevOps Agent..."

./config.sh \
    --unattended \
    --agent "${AZP_AGENT_NAME}" \
    --url "${AZP_URL}" \
    --auth pat \
    --token "${AZP_TOKEN}" \
    --pool "${AZP_POOL}" \
    --work "_work" \
    --replace \
    --acceptTeeEula

echo "Azure DevOps Agent Registered Successfully"

echo "Starting Agent..."

./run.sh