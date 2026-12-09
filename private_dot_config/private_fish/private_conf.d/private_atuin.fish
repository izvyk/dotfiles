# Shell history in atuin (config in ~/.atuin): Ctrl-R searches it, Ctrl-T resumes
# atuin AI (instead of fish's transpose-chars; Alt-T still swaps words).
status is-interactive; and type -q atuin; or return

atuin init fish | source
