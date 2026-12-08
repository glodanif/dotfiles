export JAVA_HOME="$HOME/.jdks/openjdk-26"
export ANDROID_HOME="$HOME/Development/Tools/android-sdk"
export CHROME_EXECUTABLE="/usr/bin/brave-origin"

# Go defaults GOPATH to ~/go; AUR Go packages (fvs2 etc.) pull go in as a
# makedep, fill the module cache, then leave the dir behind when go is removed
# as an orphan. Mirrored in ~/.config/go/env for non-zsh callers.
export GOPATH="$HOME/.local/share/go"

export PATH="\
$HOME/.cargo/bin:\
$GOPATH/bin:\
$JAVA_HOME/bin:\
$HOME/Development/Tools/flutter/bin:\
$ANDROID_HOME/cmdline-tools/latest/bin:\
$ANDROID_HOME/platform-tools:\
$HOME/.local/bin:\
$PATH"

export EDITOR=nvim
export VISUAL=nvim
export BAT_THEME=ansi
export SUDO_EDITOR="$EDITOR"


# Agent command shells (zsh -c with CLAUDECODE/Codex set) get bash-ish globbing
# and splitting. Scripts don't: ZSH_EXECUTION_STRING is only set for -c, so
# #!/bin/zsh scripts the agent runs keep normal zsh semantics.
[[ -n $ZSH_EXECUTION_STRING && ( -n $CLAUDECODE || -n $CODEX_THREAD_ID ) ]] &&
  setopt sh_word_split no_nomatch no_equals

# SSH logins don't inherit the desktop's SSH_AUTH_SOCK; reuse the running
# gcr-ssh-agent so keys unlocked on the desktop (or via ssh-add here) work.
[[ -n $SSH_CONNECTION && -S /run/user/$UID/gcr/ssh ]] && export SSH_AUTH_SOCK=/run/user/$UID/gcr/ssh
