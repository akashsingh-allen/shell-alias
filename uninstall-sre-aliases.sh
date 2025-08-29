#!/bin/bash
# SRE Aliases Uninstallation Script
# This script removes SRE aliases from all shell configurations

set -e

echo "🗑️  Uninstalling SRE Aliases..."

# Remove symlink
if [ -L "$HOME/sre-aliases.sh" ]; then
    echo "📎 Removing symlink: $HOME/sre-aliases.sh"
    rm "$HOME/sre-aliases.sh"
fi

# Function to remove aliases loading from a config file
remove_from_config() {
    local config_file="$1"
    
    if [ -f "$config_file" ]; then
        if grep -q "sre-aliases.sh" "$config_file"; then
            echo "📝 Cleaning $config_file"
            # Create a temporary file without the SRE aliases section
            grep -v -A 3 "Load SRE aliases\|sre-aliases.sh" "$config_file" > "${config_file}.tmp" || true
            # Remove empty lines at the end
            sed -i '' -e :a -e '/^\s*$/d;N;ba' "${config_file}.tmp" 2>/dev/null || true
            mv "${config_file}.tmp" "$config_file"
        else
            echo "✅ $config_file was not configured"
        fi
    fi
}

# Remove from all shell configuration files
remove_from_config "$HOME/.zshrc"
remove_from_config "$HOME/.zprofile"
remove_from_config "$HOME/.bash_profile"
remove_from_config "$HOME/.bashrc"
remove_from_config "$HOME/.profile"

echo ""
echo "✅ SRE Aliases uninstallation complete!"
echo ""
echo "📋 What was removed:"
echo "  • Symlink: $HOME/sre-aliases.sh"
echo "  • Shell config entries from all profile files"
echo ""
echo "📂 Preserved files:"
echo "  • Main aliases file: ~/.config/shell/sre-aliases.sh"
echo "  • Backup file: ~/sre-aliases.sh.backup"
echo ""
echo "🔄 Changes will take effect in new terminal sessions"
echo "🔧 To reinstall: ~/.config/shell/install-sre-aliases.sh"
