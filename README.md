# tmux-freeze

Freeze a running tmux session into a standalone bash script that rebuilds it.

```bash
tmux freeze 0            # -> ./0.tmux.sh
tmux freeze work ~/w.sh  # custom output
./0.tmux.sh              # restore as session "0"
./0.tmux.sh other        # restore under another name
```

## what gets restored

| pane state              | on restore                                         |
|-------------------------|----------------------------------------------------|
| idle shell              | shell in same cwd                                  |
| Claude Code             | `claude --resume <session-id>` run, in its cwd     |
| vim / nvim              | reopened with every loaded file                    |
| any other process       | command typed at the prompt, **not** run           |

Also: window order, names (only manually set ones), exact pane layout,
active window/pane, zoom.

## how

- foreground job: the pane tty's foreground process group (`/proc/<pid>/stat`)
- Claude session id: `~/.claude/sessions/<pid>.json`, checked against
  process start time so stale pid files are ignored
- vim files: swap files vim keeps open (`/proc/<pid>/fd`) + its arg list

## install

```bash
ln -s "$PWD/tmux-freeze" ~/.local/bin/tmux-freeze
echo "source $PWD/tmux-dispatch.bash" >> ~/.bashrc
```

`tmux-dispatch.bash` makes `tmux <name>` run any `tmux-<name>` on PATH,
git-style. Without it use `tmux-freeze 0`.

Requires Linux (`/proc`), python3, tmux >= 3.0.

## limits

- Claude flags other than the session id (`--model`, ...) are not kept
- for pipelines only the first command is captured
- vim buffers opened without a swap file (`noswapfile`) are missed
