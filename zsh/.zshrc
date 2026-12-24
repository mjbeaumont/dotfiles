DISABLE_MAGIC_FUNCTIONS=true
ZSH_THEME="avit"
ZSH_DISABLE_COMPFIX="true"
ZSH_CUSTOM=$HOME/.config/zsh/custom
EDITOR=nvim
VI_MODE_RESET_PROMPT_ON_MODE_CHANGE=true
VI_MODE_SET_CURSOR=true
KEYTIMEOUT=1

#Path to your oh-my-zsh installation.
export ZSH="/Users/matthewbeaumont/.oh-my-zsh"

plugins=(
    aws
    ag
    docker  
    docker-compose
    frontend-search
    git 
    zsh-vi-mode
)

source $ZSH/oh-my-zsh.sh

function zvm_after_init() {
  source $ZSH_CUSTOM/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
  source $ZSH_CUSTOM/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

  # shortcut to accept zsh autosuggest
  bindkey "^ " autosuggest-accept

  # zsh-vi-mode resets keymaps when it starts, so load these again
  source $ZSH_CUSTOM/keybindings.zsh
  
  # initialize fzf
  [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
}

# User configuration

# intialize zoxide
eval "$(zoxide init zsh --cmd j)"


# tabtab source for packages
# uninstall by removing these lines
[[ -f ~/.config/tabtab/zsh/__tabtab.zsh ]] && . ~/.config/tabtab/zsh/__tabtab.zsh || true

# pnpm
export PNPM_HOME="/Users/MatthewBeaumont/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

[ -f ~/.config/.private_env ] && source ~/.config/.private_env
export PATH="$HOME/.local/bin:$PATH"

# Anchor CLAUDE_PROJECT_DIR at the git root so repo hooks that resolve
# "$CLAUDE_PROJECT_DIR/..." work when launching `claude` from a subdir.
claude() {
  CLAUDE_PROJECT_DIR="$(git rev-parse --show-toplevel 2>/dev/null || pwd)" command claude "$@"
}
