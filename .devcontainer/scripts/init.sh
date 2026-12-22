#!/usr/bin/env bash

set -Eeuo pipefail


function install_tools() {
  # Install .NET Entity Framework tool globally
  dotnet tool install -g dotnet-ef

  # Architecture
  ARCH=$(uname -m)
    case "${ARCH}" in
      x86_64|amd64) ARCHITECTURE="amd64"; AWS_ARCH="x86_64" ;;
      aarch64|arm64) ARCHITECTURE="arm64"; AWS_ARCH="aarch64" ;;
      *) echo "Unsupported architecture: ${ARCH}" >&2; exit 1 ;;
    esac
  echo "Architecture detected: ${ARCH}, Architecture: ${ARCHITECTURE}, AWS architecture: ${AWS_ARCH}"

  apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    bash-completion \
    curl \
    git \
    jq \
    libxml2-utils \
    ssh \
    unzip \
    vim \
    wget \
    yq

  # Install Azure CLI
  if ! command -v az >/dev/null 2>&1; then
    echo "Installing Azure CLI..."
    curl -sL https://aka.ms/InstallAzureCLIDeb | bash
  fi

  # Install AWS CLI v2
  curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-${AWS_ARCH}.zip" -o "/tmp/awscliv2.zip"
  rm -rf /tmp/aws
  unzip -oq /tmp/awscliv2.zip -d /tmp
  if command -v aws >/dev/null 2>&1; then
    echo "Upgrading AWS CLI to the latest version..."
    /tmp/aws/install --update
  else
    echo "Installing AWS CLI..."
    /tmp/aws/install

    # Cleanup temporary files
    rm -f /tmp/aws*.zip
    rm -rf /tmp/aws
  fi

  # Install Copilot CLI
  if ! command -v copilot >/dev/null 2>&1; then
    echo "Installing copilot CLI..."
    curl -fsSL https://gh.io/copilot-install | bash
  fi

  # Install JFrog CLI
  if ! command -v jf >/dev/null 2>&1; then
    echo "Installing JFrog CLI..."
    wget -qO /usr/local/bin/jf "https://releases.jfrog.io/artifactory/jfrog-cli/v2-jf/[RELEASE]/jfrog-cli-linux-${ARCHITECTURE}/jf"
    chmod +x /usr/local/bin/jf
  fi
}


# Execut function(s)
install_tools
