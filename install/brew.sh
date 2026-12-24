# Install packages
taps=(
  FelixKratz/formulae
)

apps=(
   ansible
   awscli
   cmake
   docker-compose
   eza
   fd
   fontconfig
   freetype
   fzf
   gh
   ghostscript
   gist
   git
   gitleaks
   htop
   httpie
   imagemagick
   jq
   lazydocker
   lazygit
   luajit
   navi
   neovim
   neovim-remote
   node
   nvm
   python
   ripgrep
   rtk
   rust
   asmvik/formulae/skhd
   stow
   stylua
   the_silver_searcher
   tldr
   tmux
   tmuxinator
   tree
   tree-sitter
   tree-sitter-cli
   webp
   wget
   asmvik/formulae/yabai
   zoxide
   zsh
   zsh-vi-mode
)

brew tap "${taps[@]}"
brew install "${apps[@]}"

# Git comes with diff-highlight, but isn't in the PATH
ln -sf "$(brew --prefix)/share/git-core/contrib/diff-highlight/diff-highlight" /usr/local/bin/diff-highlight
