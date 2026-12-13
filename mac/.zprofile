export PATH="/opt/local/bin:/opt/local/sbin:$PATH"  # MacPorts
export PATH="$HOME/go/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"  # local bin overrides everything

if [[ -f "$HOME/.env" ]]; then
	set -a
	. ~/.env
	set +a
fi
