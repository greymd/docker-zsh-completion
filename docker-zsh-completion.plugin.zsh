fpath+=(
    "${0:A:h}/completions"
    "${0:A:h}/docker/cli/master/contrib/completion/zsh"
    "${0:A:h}/docker/compose/master/contrib/completion/zsh"
)

# Some plugin managers load plugins after compinit.
if (( $+functions[compdef] )); then
    compdef -an _docker docker dockerd
    compdef -an _docker-compose docker-compose
    compdef -anp _docker_compose docker
fi
