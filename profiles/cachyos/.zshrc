# GPG-agent SSH integration
if command -v gpgconf >/dev/null 2>&1; then
  if [[ -o interactive ]]; then
    export GPG_TTY="$(tty)"
  fi

  # Set USE_GPG_SSH_AGENT=1 to opt into GPG's SSH agent.
  if [[ "${USE_GPG_SSH_AGENT:-0}" == 1 ]]; then
    gpg_ssh_socket="$(gpgconf --list-dirs agent-ssh-socket 2>/dev/null)"
    if [[ -S "$gpg_ssh_socket" ]] && command -v ssh-add >/dev/null 2>&1; then
      # ssh-add exits 1 when the agent is reachable but has no identities.
      agent_status=0
      SSH_AUTH_SOCK="$gpg_ssh_socket" ssh-add -l >/dev/null 2>&1 || agent_status=$?
      if (( agent_status <= 1 )); then
        unset SSH_AGENT_PID
        export SSH_AUTH_SOCK="$gpg_ssh_socket"
      fi
    fi
  fi
fi

# Various aliases
alias codex="codex --yolo"
alias ll="ls -la"
alias la="ls -a"
alias lt="tree -a"

# Call pi programatically for quick oneshots
piq() { pi -p --no-session --no-context-files --no-extensions --no-skills --no-prompt-templates --model openai-codex/gpt-5.4-mini --append-system-prompt "Be concise. Prefer direct answers. You're running non-interactively without any tools, skills, or extensions. Stray from markdown where you can." "$@"; }

# Starship Shell
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# Env Variables
export PATH="$HOME/.cargo/bin:$PATH"
if [[ "$OSTYPE" == darwin* ]]; then
  export HOMEBREW_NO_AUTO_UPDATE=1
fi

# Windsurf, when installed
WINDSURF_BIN="$HOME/.codeium/windsurf/bin"
if [[ -d "$WINDSURF_BIN" ]]; then
  export PATH="$WINDSURF_BIN:$PATH"
fi
