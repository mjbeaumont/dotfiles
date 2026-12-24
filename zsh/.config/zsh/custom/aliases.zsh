# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
alias bsrestart="brew services restart"
alias bsstart="brew services start"
alias bsstop="brew services stop"
alias gafz="git ls-files -m -o --exclude-standard | fzf --print0 -m | xargs -0 -t -o git add"
alias l='eza --color=always --color-scale=all --color-scale-mode=gradient --icons=always --group-directories-first'
alias ll='eza --color=always --color-scale=all --color-scale-mode=gradient --icons=always --group-directories-first -l --git -h'
alias la='eza --color=always --color-scale=all --color-scale-mode=gradient --icons=always --group-directories-first -a'
alias lla='eza --color=always --color-scale=all --color-scale-mode=gradient --icons=always --group-directories-first -a -l --git -h'
alias rz=". ~/.zshrc"
alias tmux="tmux -2"
alias ta="t a -t"
alias test_stripe_webhooks="~/test_stripe_webhooks.sh"
alias tls="t ls"
alias tn="t new -t"
alias tx="tmuxinator"
alias vim=nvim
alias vimc="nvim ~/.config/nvim/init.vim"
alias vimgolf="docker run --rm -it -e "key=YOUR_VIMGOLF_KEY" hettomei/vimgolf"
alias ryr="yabai --restart-service"
alias ry="reset-yabai-spaces && yabai -m rule --apply"
alias chromedebug="/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --remote-debugging-port=9222 --user-data-dir=/tmp/chrome-debug"
alias rmnm="find . -name 'node_modules' -type d -prune -exec rm -rf '{}' +"

# ag is unmaintained (2018); rg is its successor. See note on flag differences.
alias ag='rg'
