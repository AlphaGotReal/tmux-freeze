# source from ~/.bashrc or ~/.zshrc: `tmux <name> ...` runs `tmux-<name>` if on PATH
tmux() {
    local ext_cmd="tmux-$1"
    if [[ $# -gt 0 ]] && command -v "$ext_cmd" >/dev/null; then
        shift
        "$ext_cmd" "$@"
        return
    fi
    command tmux "$@"
}
