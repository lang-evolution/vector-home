export PATH="$HOME/.bun/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.custom-commands:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="bin/:$PATH" # Local bin folder of any project

export EDITOR="hx"
export HISTCONTROL="ignorespace"

ssh-add -q ~/.ssh/id_ed25519

eval "$(starship init bash)"
