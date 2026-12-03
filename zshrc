# .zshrc is for 'interactive' shells. It is sourced each time a new
# terminal session is started.

function () {
    local cfg="$HOME/.config/zsh"

    # Variables sourced first as they are a dependency for other configs
    source "$cfg/vars.zsh"

    for file in $cfg/*.zsh; do
        [[ $file == $cfg/vars.zsh ]] && continue
        [[ $file == $cfg/cs50.zsh ]] && continue

        source $file
    done
}
