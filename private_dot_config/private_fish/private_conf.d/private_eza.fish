# ls through eza, like in ~/.bashrc. Without eza, fish's own ls, ll and la stay.
status is-interactive; and type -q eza; or return

alias ls 'eza --git --group-directories-first'
alias ll 'ls -l'
alias la 'ls -la'
alias lt 'ls -lT'
alias l 'ls -F'
