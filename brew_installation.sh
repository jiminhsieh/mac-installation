#!/usr/bin/env bash

set -e

main() {
  local environment="${1:-personal}"
  local cli_tools=(
    jq q git gh tmux glances thefuck wget curl
    sbt gradle maven scala python node vim wrk cloc grep container
    pi-coding-agent zsh
  )
  local casks=(
    brave-origin bitwarden ghostty spotify chatgpt firefox keka
    fork intellij-idea visual-studio-code sublime-text zed
  )

  case "$environment" in
    personal) casks+=(iina discord slack) ;;
    work) casks+=(dbeaver-community) ;;
    *)
      echo "Usage: $0 [personal|work]" >&2
      return 2
      ;;
  esac

  # CLI tools
  brew install "${cli_tools[@]}"

  # Desktop applications
  brew install --cask "${casks[@]}"
}

main "$@"

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
brew install zsh-autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
