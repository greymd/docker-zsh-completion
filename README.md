LAST UPDATE:2026-12-27

# docker-zsh-completion
Zsh completion for [docker](https://www.docker.com/), `docker compose` and [docker-compose](https://github.com/docker/compose).
Completion files on the original repositories are automatically imported to this repository every week. The schduled job is running to update them (please refer to [GitHub Actions workflow](.github/workflows) which is used by the batch).

The plugin registers completion files in Zsh's `fpath`. For `docker compose`, it asks the installed Docker CLI and Compose plugin for completions. For example, try `docker compose bu<Tab>` or `docker compose up --bu<Tab>`. This requires a CLI with native Compose completion support. The standalone `docker-compose` command keeps its own completion file.

## Installation

### For [zplug](https://github.com/zplug/zplug) users:

```sh
zplug "greymd/docker-zsh-completion"
```

### For [Antigen](http://antigen.sharats.me/) users:

```sh
antigen bundle "greymd/docker-zsh-completion"
```

## Why it is helpful?
It is good to manage completion files with Zsh's plugin managers. Because it is easy to delete particular completion function no longer used.
However, plugin managers clone whole repositories for each plugin. Completion file for `docker` command is in the [`docker/cli`](https://github.com/docker/cli) repository. But it has slightly big repository size. It is waste of the disk space to download whole of the repository only for single Zsh completion file. The reason why I made it.
