sudo launchctl config user umask 077


# Manually install:
#   MacPorts
#   Rust

sudo port install \
	age \
	claude-code \
	coreutils \
	go \
	jujutsu \
	uv

uv python install

go install github.com/go-delve/delve/cmd/dlv@latest
go install github.com/nao1215/gup@latest
go install golang.org/x/tools/gopls@latest
go install mvdan.cc/gofumpt@latest

cargo install \
	cargo-edit \
	cargo-update


# Delete an override with:
#   defaults delete <section> <setting>
# For example:
#   defaults delete com.apple.dock autohide-time-modifier

# Dock
defaults write com.apple.dock autohide-time-modifier -float 0.167
defaults write com.apple.dock autohide-delay -float 0
killall Dock

# Finder
defaults write com.apple.finder AppleShowAllFiles -boolean true
killall Finder
