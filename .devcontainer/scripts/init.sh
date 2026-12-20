#!/usr/bin/env bash

# set -Eeuo pipefail

function install() {
  apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    bash-completion \
    curl \
    git \
    jq \
    libxml2-utils \
    vim \
    yq

  dotnet tool install -g dotnet-ef
}

function autocomplete() {
  source /usr/share/bash-completion/completions/git
  curl -o /etc/bash_completion.d/docker \
    https://raw.githubusercontent.com/docker/docker-ce/master/components/cli/contrib/completion/bash/docker
  source ~/.bashrc
}

# Execut function(s)
install
autocomplete