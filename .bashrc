#!/usr/bin/env bash
# shellcheck disable=SC1090,SC1091

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# Source bash_profile for interactive shells
# shellcheck disable=SC2154
[ -n "$PS1" ] && source ~/.bash_profile

# Kubectl completion (conditional)
if command -v kubectl &>/dev/null; then
  source <(kubectl completion bash)
  complete -o default -F __start_kubectl k
fi

# Google Cloud SDK (conditional)
for gcloud_inc in \
  "/opt/homebrew/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/path.bash.inc" \
  "/opt/homebrew/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.bash.inc" \
  "/usr/share/google-cloud-sdk/path.bash.inc" \
  "/usr/share/google-cloud-sdk/completion.bash.inc"; do
  [ -f "$gcloud_inc" ] && source "$gcloud_inc"
done
unset gcloud_inc

# Cargo environment (conditional)
[ -f "${HOME}/.cargo/env" ] && source "${HOME}/.cargo/env"

# Node for non-interactive shells (e.g. Pi): fnm default alias, version-independent
_fnm_default="${HOME}/.local/share/fnm/aliases/default/bin"
[ -d "$_fnm_default" ] && export PATH="${_fnm_default}:${PATH}"
unset _fnm_default
