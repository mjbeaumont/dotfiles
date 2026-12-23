taps=(
    homebrew/cask-fonts
)

apps=(
    1password
    alfred
    altair-graphql-client
    firefox
    font-victor-mono
    font-fira-code
    font-fontawesome
    font-hack-nerd-font
    google-chrome
    insomnia
    karabiner-elements
    keycastr
    kitty
    meetingbar
    ngrok
    postico
    postman
    sf-symbols
    slack
    spotify
    vlc
    zoom
)

brew tap "${taps[@]}"
brew install "${apps[@]}" --cask
