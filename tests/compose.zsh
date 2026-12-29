# Run with zsh -f tests/compose.zsh. No Docker installation is required.
set -e
autoload -Uz compinit
compinit -i -D
source "${0:A:h:h}/docker-zsh-completion.plugin.zsh"

fail() { print -u2 -- "$@"; exit 1 }
[[ -n ${_patcomps[docker]} ]] || fail 'Missing Docker completion hook'
[[ -n ${_comps[docker]} && -n ${_comps[dockerd]} && -n ${_comps[docker-compose]} ]] ||
    fail 'Missing bundled completions'

# Capture the candidates passed to Zsh instead of starting the line editor.
_describe() { matches=("${(@P)2}") }
docker() {
    case "$*" in
        ('__complete compose bu') print -r -- $'build\tBuild services\n:4' ;;
        ('__complete --context dev compose up --bu') print -r -- $'--build\tBuild images\n:4' ;;
        ('__complete compose -f my project.yml up ')
            [[ $# == 6 && $4 == 'my project.yml' && -z $6 ]] || return 1
            print -r -- $'frontend\n:4' ;;
        (*) return 1 ;;
    esac
}

check() {
    local expected=$1
    shift
    local -a words=("$@") matches
    local CURRENT=$# PREFIX=$argv[-1] _compskip
    "${_patcomps[docker]}" || fail "No completion for $*"
    [[ $matches[1] == "$expected" && $_compskip == all ]] || fail "Unexpected result for $*"
}

check 'build:Build services' docker compose bu
check '--build:Build images' docker --context dev compose up --bu
check frontend docker compose -f 'my\ project.yml' up ''

# Leave unrelated commands and older versions of Docker to the normal handler.
check_fallback() {
    local -a words=("$@")
    local CURRENT=$# PREFIX=$argv[-1] _compskip
    "${_patcomps[docker]}" && fail "Intercepted $*"
    [[ -z $_compskip ]] || fail "Skipped normal completion for $*"
}
check_fallback docker run compose bu
check_fallback docker compose unsupported
