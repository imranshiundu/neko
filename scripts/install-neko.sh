#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="${1:-$HOME/Code/neko}"
CONFIG_DIR="${HOME}/.config/neko"
BIN_TARGET="/usr/local/bin/neko"

mkdir -p "$CONFIG_DIR/functions/agents/neko/bin"

if [[ ! -f "$CONFIG_DIR/config.yaml" ]]; then
  cp "$REPO_DIR/examples/neko/config.yaml.example" "$CONFIG_DIR/config.yaml"
fi

cp "$REPO_DIR/examples/neko/functions/agents.txt" "$CONFIG_DIR/functions/agents.txt"
cp "$REPO_DIR/examples/neko/functions/agents/neko/index.yaml" "$CONFIG_DIR/functions/agents/neko/index.yaml"
cp "$REPO_DIR/examples/neko/functions/agents/neko/README.md" "$CONFIG_DIR/functions/agents/neko/README.md"
cp "$REPO_DIR/examples/neko/functions/agents/neko/functions.json" "$CONFIG_DIR/functions/agents/neko/functions.json"
cp "$REPO_DIR/examples/neko/functions/agents/neko/bin/neko" "$CONFIG_DIR/functions/agents/neko/bin/neko"
chmod +x "$CONFIG_DIR/functions/agents/neko/bin/neko"

chmod +x "$REPO_DIR/scripts/neko-wrapper.sh"

cat > /tmp/neko-wrapper <<EOF
#!/usr/bin/env bash
exec "$REPO_DIR/scripts/neko-wrapper.sh" "\$@"
EOF
chmod +x /tmp/neko-wrapper
sudo mv /tmp/neko-wrapper "$BIN_TARGET"

echo "Neko installed. Edit $CONFIG_DIR/config.yaml to set your real credentials if needed."
