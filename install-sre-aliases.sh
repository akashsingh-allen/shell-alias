#!/bin/bash
# SRE Aliases Installation Script
# This script installs or updates SRE aliases across all shell configurations

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ALIASES_FILE="$SCRIPT_DIR/sre-aliases.sh"
HOME_LINK="$HOME/sre-aliases.sh"

echo "🚀 Installing SRE Aliases..."

# Check if aliases file exists
if [ ! -f "$ALIASES_FILE" ]; then
    echo "❌ Error: $ALIASES_FILE not found!"
    exit 1
fi

# Create symlink in home directory
echo "📎 Creating symlink: $HOME_LINK -> $ALIASES_FILE"
ln -sf "$ALIASES_FILE" "$HOME_LINK"

# Function to add aliases loading to a config file
add_to_config() {
    local config_file="$1"
    local comment="$2"
    
    if [ -f "$config_file" ]; then
        # Check if already configured
        if grep -q "sre-aliases.sh" "$config_file"; then
            echo "✅ $config_file already configured"
            return
        fi
        
        echo "📝 Adding to $config_file"
        cat >> "$config_file" << EOF

# Load SRE aliases ($comment)
if [ -f "\$HOME/sre-aliases.sh" ]; then
    source "\$HOME/sre-aliases.sh"
fi
EOF
    else
        echo "📄 Creating $config_file"
        cat > "$config_file" << EOF
# Load SRE aliases ($comment)
if [ -f "\$HOME/sre-aliases.sh" ]; then
    source "\$HOME/sre-aliases.sh"
fi
EOF
    fi
}

# Add to all shell configuration files
add_to_config "$HOME/.zshrc" "zsh interactive shells"
add_to_config "$HOME/.zprofile" "zsh login shells"
add_to_config "$HOME/.bash_profile" "bash login shells"
add_to_config "$HOME/.bashrc" "bash interactive shells"
add_to_config "$HOME/.profile" "universal shell compatibility"

# Set proper permissions
chmod +x "$ALIASES_FILE"
chmod +x "$0"

echo ""
echo "✅ SRE Aliases installation complete!"
echo ""
echo "📋 What was installed:"
echo "  • Main aliases file: $ALIASES_FILE"
echo "  • Home symlink: $HOME_LINK"
echo "  • Shell configs updated: .zshrc, .zprofile, .bash_profile, .bashrc, .profile"
echo ""
echo "🔄 To apply changes:"
echo "  • Open a new terminal window, OR"
echo "  • Run: source ~/.zshrc (or your shell's config file)"
echo ""
echo "📖 For help: sre-help"
echo "🔧 To uninstall: ~/.config/shell/uninstall-sre-aliases.sh"
