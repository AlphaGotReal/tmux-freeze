# tmux-freeze

Freeze a running tmux session into a bash script that rebuilds it.

## install

```bash
git clone --depth 1 https://github.com/AlphaGotReal/tmux-freeze.git ~/.tmux-freeze
~/.tmux-freeze/install
```

Uninstall: `~/.tmux-freeze/install --uninstall && rm -rf ~/.tmux-freeze`

Needs Linux, python3, tmux >= 3.0.

## usage

```bash
tmux freeze 0                 # save session 0 -> ./0.tmux.sh
tmux freeze work ~/work.sh    # save session "work" to a chosen file
./0.tmux.sh                   # restore as session "0"
./0.tmux.sh dev               # restore under the name "dev"
```

## what is restored

| pane running  | restored as                                   |
|---------------|-----------------------------------------------|
| shell         | shell in the same directory                   |
| claude        | `claude --resume <id>` in its directory       |
| vim / nvim    | vim with the same files                       |
| anything else | command typed at the prompt, not run          |

Plus window order, names, pane layout, active pane, zoom.

## limits

- claude flags other than the session id are dropped
- pipelines: only the first command is kept
- vim buffers without a swap file are missed
