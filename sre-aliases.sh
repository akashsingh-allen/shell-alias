#!/bin/bash
# SRE Aliases - Comprehensive collection of aliases for Site Reliability Engineering
# Source this file in your ~/.zshrc: source ~/sre-aliases.sh

# =============================================================================
# KUBECTL ALIASES
# =============================================================================

# Basic kubectl shortcuts
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get services'
alias kgd='kubectl get deployments'
alias kgn='kubectl get nodes'
alias kgns='kubectl get namespaces'
alias kgpv='kubectl get pv'
alias kgpvc='kubectl get pvc'
alias kgi='kubectl get ingress'
alias kgcm='kubectl get configmaps'
alias kgsec='kubectl get secrets'

# Describe resources
alias kdp='kubectl describe pod'
alias kds='kubectl describe service'
alias kdd='kubectl describe deployment'
alias kdn='kubectl describe node'
alias kdpv='kubectl describe pv'
alias kdpvc='kubectl describe pvc'
alias kdi='kubectl describe ingress'

# Logs and debugging
alias kl='kubectl logs'
alias klf='kubectl logs -f'
alias kex='kubectl exec -it'
alias kpf='kubectl port-forward'

# Apply and delete
alias ka='kubectl apply -f'
alias kdel='kubectl delete'
alias kdelp='kubectl delete pod'
alias kdels='kubectl delete service'
alias kdeld='kubectl delete deployment'

# Get with wide output and watch
alias kgpw='kubectl get pods -o wide'
alias kgsw='kubectl get services -o wide'
alias kgdw='kubectl get deployments -o wide'
alias kgnw='kubectl get nodes -o wide'

# Watch resources
alias kgpww='kubectl get pods -w'
alias kgdww='kubectl get deployments -w'
alias kgsww='kubectl get services -w'

# Namespace shortcuts
alias kgcns='kubectl config get-contexts'
alias kccns='kubectl config current-context'

# Top commands
alias ktop='kubectl top'
alias ktopn='kubectl top nodes'
alias ktopp='kubectl top pods'

# Get all resources
alias kga='kubectl get all'
alias kgaa='kubectl get all --all-namespaces'

# YAML output
alias kgpy='kubectl get pods -o yaml'
alias kgdy='kubectl get deployments -o yaml'
alias kgsy='kubectl get services -o yaml'

# JSON output
alias kgpj='kubectl get pods -o json'
alias kgdj='kubectl get deployments -o json'
alias kgsj='kubectl get services -o json'

# Scale deployments
alias kscale='kubectl scale deployment'

# Edit resources
alias kedit='kubectl edit'

# Rollout commands
alias krollout='kubectl rollout'
alias krolloutstatus='kubectl rollout status'
alias krollouthistory='kubectl rollout history'
alias krolloutundo='kubectl rollout undo'

# =============================================================================
# GIT ALIASES
# =============================================================================

# Basic git shortcuts
alias g='git'
alias gs='git status'
alias ga='git add'
alias gaa='git add --all'
alias gc='git commit'
alias gcm='git commit -m'
alias gcam='git commit -am'
alias gp='git push'
alias gpl='git pull'
alias gf='git fetch'
alias gco='git checkout'
alias gcb='git checkout -b'
alias gb='git branch'
alias gba='git branch -a'
alias gbd='git branch -d'
alias gbD='git branch -D'
alias gm='git merge'
alias gr='git rebase'
alias gri='git rebase -i'
alias gst='git stash'
alias gstp='git stash pop'
alias gstl='git stash list'
alias gd='git diff'
alias gdc='git diff --cached'
alias gl='git log'
alias glo='git log --oneline'
alias glog='git log --oneline --graph --decorate'
alias gloga='git log --oneline --graph --decorate --all'

# Advanced git aliases
alias grhh='git reset --hard HEAD'
alias grh='git reset HEAD'
alias gundo='git reset HEAD~1'
alias gclean='git clean -fd'
alias gcp='git cherry-pick'
alias gtag='git tag'
alias gshow='git show'
alias gbl='git blame'
alias gwho='git shortlog -sn'
alias gignore='git update-index --assume-unchanged'
alias gunignore='git update-index --no-assume-unchanged'

# Remote operations
alias gremote='git remote'
alias gremotev='git remote -v'
alias grao='git remote add origin'
alias grso='git remote set-url origin'

# Push/pull shortcuts
alias gpom='git push origin main'
alias gpod='git push origin develop'
alias gplom='git pull origin main'
alias gplod='git pull origin develop'
alias gpf='git push --force-with-lease'

# Branch management
alias gmain='git checkout main'
alias gmaster='git checkout master'
alias gdevelop='git checkout develop'
alias gnew='git checkout -b'

# =============================================================================
# DOCKER ALIASES
# =============================================================================

alias d='docker'
alias dps='docker ps'
alias dpsa='docker ps -a'
alias di='docker images'
alias drmi='docker rmi'
alias drm='docker rm'
alias drun='docker run'
alias dexec='docker exec -it'
alias dlogs='docker logs'
alias dlogsf='docker logs -f'
alias dstop='docker stop'
alias dstart='docker start'
alias drestart='docker restart'
alias dbuild='docker build'
alias dpull='docker pull'
alias dpush='docker push'
alias dclean='docker system prune -f'
alias dcleanall='docker system prune -af'

# Docker Compose aliases
alias dc='docker-compose'
alias dcu='docker-compose up'
alias dcud='docker-compose up -d'
alias dcd='docker-compose down'
alias dcr='docker-compose restart'
alias dcl='docker-compose logs'
alias dclf='docker-compose logs -f'
alias dcps='docker-compose ps'
alias dcbuild='docker-compose build'
alias dcpull='docker-compose pull'

# =============================================================================
# TERRAFORM ALIASES
# =============================================================================

alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfv='terraform validate'
alias tff='terraform fmt'
alias tfs='terraform show'
alias tfsl='terraform state list'
alias tfss='terraform state show'
alias tfo='terraform output'
alias tfr='terraform refresh'
alias tfw='terraform workspace'

# Terragrunt aliases
alias tg='terragrunt'
alias tgi='terragrunt init'
alias tgp='terragrunt plan'
alias tga='terragrunt apply'
alias tgd='terragrunt destroy'
alias tgv='terragrunt validate'
alias tgf='terragrunt fmt'

# =============================================================================
# GENERAL SRE UTILITIES
# =============================================================================

# System monitoring
alias htop='htop'
alias df='df -h'
alias du='du -h'
alias free='free -h'
alias ps='ps aux'
alias netstat='netstat -tuln'
alias ss='ss -tuln'

# File operations
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'

# Network utilities
alias ping='ping -c 5'
alias wget='wget -c'
alias curl='curl -L'
alias myip='curl -s https://ipinfo.io/ip'
alias localip='ipconfig getifaddr en0'

# Text processing
alias cat='cat -n'
alias less='less -R'
alias tree='tree -C'
alias json='python -m json.tool'
alias yaml='python -c "import sys, yaml, json; print(yaml.safe_load(sys.stdin))"'

# Process management
alias pgrep='pgrep -f'
alias pkill='pkill -f'
alias killall='killall'

# =============================================================================
# KUBERNETES CONTEXT AND NAMESPACE HELPERS
# =============================================================================

# Function to switch kubectl context easily
kctx() {
    if [ $# -eq 0 ]; then
        kubectl config get-contexts
    else
        kubectl config use-context "$1"
    fi
}

# Function to switch kubectl namespace easily
# Unalias first in case there's a conflict
unalias kns 2>/dev/null || true
kns() {
    if [ $# -eq 0 ]; then
        kubectl get namespaces
    else
        kubectl config set-context --current --namespace="$1"
    fi
}

# Function to get all pods in all namespaces with node info
kgpan() {
    kubectl get pods --all-namespaces -o wide --sort-by='.spec.nodeName'
}

# Function to get pod logs from all containers
klogs() {
    if [ $# -eq 0 ]; then
        echo "Usage: klogs <pod-name> [namespace]"
        return 1
    fi
    local namespace=""
    if [ $# -eq 2 ]; then
        namespace="-n $2"
    fi
    kubectl logs $namespace "$1" --all-containers=true
}

# Function to describe all resources of a type
kda() {
    if [ $# -eq 0 ]; then
        echo "Usage: kda <resource-type> [namespace]"
        return 1
    fi
    local namespace=""
    if [ $# -eq 2 ]; then
        namespace="-n $2"
    fi
    kubectl get $namespace "$1" -o name | xargs -I {} kubectl describe $namespace {}
}

# =============================================================================
# GIT WORKFLOW HELPERS
# =============================================================================

# Function to create and push a new branch
gnewpush() {
    if [ $# -eq 0 ]; then
        echo "Usage: gnewpush <branch-name>"
        return 1
    fi
    git checkout -b "$1" && git push -u origin "$1"
}

# Function to squash last n commits
gsquash() {
    if [ $# -eq 0 ]; then
        echo "Usage: gsquash <number-of-commits>"
        return 1
    fi
    git reset --soft HEAD~"$1" && git commit
}

# Function to sync fork with upstream
gsync() {
    git fetch upstream
    git checkout main
    git merge upstream/main
    git push origin main
}

# =============================================================================
# INFRASTRUCTURE HELPERS
# =============================================================================

# Function to tail logs from multiple pods
ktail() {
    if [ $# -eq 0 ]; then
        echo "Usage: ktail <label-selector> [namespace]"
        return 1
    fi
    local namespace=""
    if [ $# -eq 2 ]; then
        namespace="-n $2"
    fi
    kubectl logs $namespace -l "$1" -f
}

# Function to get resource usage for a namespace
kresources() {
    local namespace=${1:-default}
    echo "Resource usage for namespace: $namespace"
    echo "=================================="
    kubectl top pods -n "$namespace"
    echo ""
    kubectl describe quota -n "$namespace"
}

# Function to backup kubectl resources
kbackup() {
    local namespace=${1:-default}
    local backup_dir="k8s-backup-$(date +%Y%m%d-%H%M%S)"
    mkdir -p "$backup_dir"
    
    echo "Backing up namespace: $namespace to $backup_dir"
    
    # Backup common resources
    for resource in deployments services configmaps secrets ingresses persistentvolumeclaims; do
        kubectl get "$resource" -n "$namespace" -o yaml > "$backup_dir/$resource.yaml"
    done
    
    echo "Backup completed in $backup_dir"
}

# =============================================================================
# COMPLETION AND HELP
# =============================================================================

# Enable kubectl completion for aliases (only if kubectl and completion system available)
if command -v kubectl > /dev/null 2>&1 && command -v compdef > /dev/null 2>&1; then
    source <(kubectl completion zsh) 2>/dev/null || true
    complete -F __start_kubectl k 2>/dev/null || true
fi

# Help function to show all SRE aliases
sre-help() {
    echo "SRE Aliases Help"
    echo "================"
    echo ""
    echo "Kubectl aliases:"
    echo "  k, kgp, kgs, kgd, kgn, kgns - Basic get commands"
    echo "  kdp, kds, kdd, kdn - Describe commands"
    echo "  kl, klf, kex, kpf - Logs and debugging"
    echo "  ka, kdel - Apply and delete"
    echo "  kns, kctx - Namespace and context switching"
    echo ""
    echo "Git aliases:"
    echo "  g, gs, ga, gc, gcm, gp, gpl - Basic git commands"
    echo "  gco, gcb, gb, gm, gr - Branch and merge operations"
    echo "  gst, gd, gl, glo - Stash, diff, and log commands"
    echo ""
    echo "Docker aliases:"
    echo "  d, dps, di, drun, dexec - Basic docker commands"
    echo "  dc, dcu, dcd, dcl - Docker compose commands"
    echo ""
    echo "Terraform aliases:"
    echo "  tf, tfi, tfp, tfa, tfd - Terraform commands"
    echo "  tg, tgi, tgp, tga, tgd - Terragrunt commands"
    echo ""
    echo "Helper functions:"
    echo "  kctx [context] - Switch kubectl context"
    echo "  kns [namespace] - Switch kubectl namespace"
    echo "  klogs <pod> [namespace] - Get logs from all containers"
    echo "  ktail <label-selector> [namespace] - Tail logs from multiple pods"
    echo "  kresources [namespace] - Show resource usage"
    echo "  kbackup [namespace] - Backup kubernetes resources"
    echo "  gnewpush <branch> - Create and push new branch"
    echo "  gsquash <n> - Squash last n commits"
    echo ""
    echo "Type 'sre-help' to see this help again."
}

echo "SRE aliases loaded! Type 'sre-help' for a list of all aliases and functions."
