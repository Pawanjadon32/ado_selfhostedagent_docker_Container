# Azure DevOps Docker-Based Self-Hosted Agent

## Overview

This project demonstrates how to build and run a **Docker-based Azure DevOps Self-Hosted Agent** using a reusable base image approach.

Instead of relying on Microsoft-hosted agents, this solution creates a custom Docker image capable of running Azure DevOps pipelines. The project follows a layered architecture so that additional DevSecOps tools (SonarQube, Gitleaks, Trivy, OWASP ZAP, JFrog CLI, etc.) can be added incrementally.

This repository is the foundation for a complete Enterprise DevSecOps pipeline.

---

# Architecture

```
                        Azure DevOps

                              │

                       Azure Pipeline

                              │

                 Self Hosted Docker Agent

                              │

        ┌───────────────────────────────────┐
        │ Ubuntu 24.04                      │
        │ Azure DevOps Agent               │
        │ Git                              │
        │ Docker CLI                       │
        │ Java                             │
        │ Python                           │
        │ Linux Utilities                  │
        └───────────────────────────────────┘

                              │

                    Pipeline Execution
```

---

# Project Structure

```
Self_hosted_agent_Container/

├── base-image/
│   ├── Dockerfile
│   └── .dockerignore
│
├── ado-devsecops-agent/
│   ├── Dockerfile
│   ├── start.sh
│   └── .dockerignore
│
└── README.md
```

---

# Solution Architecture

The implementation consists of two Docker images.

## 1. Base Image

Image Name

```
ado-agent-base:v1
```

Purpose

* Ubuntu 24.04
* Git
* Docker CLI
* OpenJDK 17
* Python 3
* Common Linux utilities

This image serves as a reusable foundation for all future Azure DevOps agents.

---

## 2. Azure DevOps Agent Image

Image Name

```
ado-devsecops-agent:v1
```

Built From

```
FROM ado-agent-base:v1
```

Responsibilities

* Download Azure DevOps Agent
* Extract Agent
* Configure runtime startup
* Register with Azure DevOps
* Execute pipeline jobs

---

# Features

* Docker-based Azure DevOps Self-Hosted Agent
* Layered Docker Image Design
* Reusable Base Image
* Automatic Agent Startup
* Automatic Azure DevOps Registration
* Non-root execution
* Easy future extensibility
* Enterprise-ready architecture

---

# Technologies Used

| Technology         | Purpose                      |
| ------------------ | ---------------------------- |
| Docker             | Containerization             |
| Ubuntu 24.04       | Base Operating System        |
| Azure DevOps       | CI/CD Platform               |
| Azure DevOps Agent | Pipeline Runner              |
| Git                | Source Control               |
| Docker CLI         | Build & Container Management |
| OpenJDK 17         | Java Runtime                 |
| Python 3           | Automation & Scripting       |

---

# Build Base Image

Navigate to the base image folder.

```bash
docker build -t ado-agent-base:v1 .
```

Verify

```bash
docker images
```

---

# Build Azure DevOps Agent Image

Navigate to the agent folder.

```bash
docker build -t ado-devsecops-agent:v1 .
```

Verify

```bash
docker images
```

---

# Running the Agent

Example

```bash
docker run -d \
  --name ado-agent \
  -e AZP_URL=https://dev.azure.com/<organization> \
  -e AZP_TOKEN=<personal-access-token> \
  -e AZP_POOL=DevSecOpsPool \
  -e AZP_AGENT_NAME=DevSecOps-Agent-01 \
  ado-devsecops-agent:v1
```

---

# Environment Variables

| Variable       | Description                   |
| -------------- | ----------------------------- |
| AZP_URL        | Azure DevOps Organization URL |
| AZP_TOKEN      | Personal Access Token (PAT)   |
| AZP_POOL       | Agent Pool Name               |
| AZP_AGENT_NAME | Agent Display Name            |

---

# Verify Agent Status

Check running container

```bash
docker ps
```

View logs

```bash
docker logs -f ado-agent
```

Azure DevOps

```
Organization Settings

↓

Agent Pools

↓

DevSecOpsPool

↓

Agents

↓

Online
```

---

# Current Implementation

Completed

* Base Image
* Azure DevOps Agent Image
* Docker-based Self-Hosted Agent
* Runtime Registration
* Non-root Execution
* Environment Variable Configuration

---

# Future Enhancements

The following tools will be integrated in upcoming phases.

* SonarQube
* Gitleaks
* Trivy
* OWASP ZAP
* JFrog CLI
* Docker Build
* Artifact Upload
* Security Reports
* Azure DevOps YAML Pipeline

---

# Planned Enterprise DevSecOps Pipeline

```
Git Push

      │

Azure DevOps

      │

Self Hosted Docker Agent

      │

Checkout Source

      │

Gitleaks

      │

Build Application

      │

Unit Testing

      │

SonarQube (SAST)

      │

Docker Build

      │

Trivy Image Scan

      │

Run Application Container

      │

OWASP ZAP (DAST)

      │

Publish Security Reports

      │

Upload Artifact to JFrog Artifactory
```

---

# Why Self-Hosted Agent?

* Full control over installed software
* Faster pipeline execution
* Reusable Docker image
* Enterprise customization
* Internal network access
* Security compliance
* Reduced dependency on hosted agents

---

# Learning Outcomes

This project demonstrates practical knowledge of:

* Docker Image Layering
* Docker Container Lifecycle
* Azure DevOps Self-Hosted Agents
* Environment Variables
* Linux Administration
* Containerized CI/CD Infrastructure
* Enterprise DevOps Architecture

---

# Next Phase

The next milestone is transforming this self-hosted agent into a complete DevSecOps agent by integrating:

* SonarQube
* Gitleaks
* Trivy
* OWASP ZAP
* JFrog CLI

followed by building an end-to-end Azure DevOps YAML pipeline with automated security scanning and artifact publishing.
