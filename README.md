# SRE Aliases Configuration

Comprehensive set of aliases and functions for Site Reliability Engineering workflows.

## 📁 Files

- `sre-aliases.sh` - Main aliases file with 200+ kubectl, git, docker, and terraform shortcuts
- `install-sre-aliases.sh` - Installation script for setting up aliases across all shells
- `uninstall-sre-aliases.sh` - Clean removal script
- `README.md` - This documentation

## 🚀 Quick Start

```bash
# The aliases are already installed and active!
# Test them out:
k get pods              # kubectl get pods
gs                      # git status
sre-help               # show all available aliases
```

## 📖 Key Aliases

### Kubectl
- `k` → `kubectl`
- `kgp` → `kubectl get pods`
- `kgs` → `kubectl get services`
- `kl` → `kubectl logs`
- `kex` → `kubectl exec -it`
- `kns [namespace]` → switch/list namespaces
- `kctx [context]` → switch/list contexts

### Git
- `g` → `git`
- `gs` → `git status`
- `ga` → `git add`
- `gc` → `git commit`
- `gp` → `git push`
- `gco` → `git checkout`
- `glog` → `git log --oneline --graph`

### Docker
- `d` → `docker`
- `dps` → `docker ps`
- `dc` → `docker-compose`
- `dcu` → `docker-compose up`

### Terraform
- `tf` → `terraform`
- `tg` → `terragrunt`

## 🔧 Management

```bash
# Reinstall/update
~/.config/shell/install-sre-aliases.sh

# Uninstall
~/.config/shell/uninstall-sre-aliases.sh

# Get help
sre-help
```

## 📂 Installation Details

The aliases are loaded from:
- `~/.zshrc` (zsh interactive)
- `~/.zprofile` (zsh login)
- `~/.bash_profile` (bash login)
- `~/.bashrc` (bash interactive)
- `~/.profile` (universal)

This ensures they work in all shell types and scenarios.

## 🔒 Permanency

✅ **Fully Permanent Setup:**
- Main file: `~/.config/shell/sre-aliases.sh`
- Symlink: `~/sre-aliases.sh`
- Backup: `~/sre-aliases.sh.backup`
- All shell configs updated
- Install/uninstall scripts provided
- Version controlled friendly location

## 🛠️ Customization

Edit `~/.config/shell/sre-aliases.sh` to add your own aliases. Changes take effect in new terminal sessions or by running:

```bash
source ~/.config/shell/sre-aliases.sh
```
