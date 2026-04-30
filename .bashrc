XDG_RUNTIME_DIR=/run/user/$(id -u)

export EDITOR=/usr/bin/micro
export VISUAL=/usr/bin/micro

. ~/.aliases

eval "$(starship init bash)"

. "$HOME/.local/bin/env"
