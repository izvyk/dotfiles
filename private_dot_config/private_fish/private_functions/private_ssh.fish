# kitty's TERM (xterm-kitty) has no terminfo on most hosts, and tmux, vim and
# htop break there. Over ssh it's xterm-256color, as Ghostty's ssh-env sends.
function ssh --wraps ssh --description 'ssh with a TERM every host knows'
    if test "$TERM" = xterm-kitty
        TERM=xterm-256color command ssh $argv
    else
        command ssh $argv
    end
end
