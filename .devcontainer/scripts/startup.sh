#!/usr/bin/env bash

set -Eeuo pipefail


function autocomplete() {
  source /usr/share/bash-completion/completions/git
  curl -o /etc/bash_completion.d/docker \
    https://raw.githubusercontent.com/docker/docker-ce/master/components/cli/contrib/completion/bash/docker

  # Enable bash completion for non-interactive shells (e.g. VS Code terminal)
  set +u
  source ~/.bashrc
  set -u
}

autocomplete
