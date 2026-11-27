alias nf="fastfetch"
alias lg="lazygit"
alias ld="lazydocker"
# Override zap-zsh/exa: its bare `--icons` swallows the next arg as its value (e.g. `ls ~/dev`)
alias ls="eza --group-directories-first --icons=auto"

# Pick an open Rex session or a project folder and switch to it
alias t="~/personal/dotfiles/bin/rex-sessionizer"
# Create a git worktree and open it in a new Rex session
alias gwt="~/personal/dotfiles/bin/gwt"
# Remove git worktrees and their Rex sessions
alias gwt-rm="~/personal/dotfiles/bin/gwt-rm"
# Add reviewers to a GitHub PR
alias gh-review="~/personal/dotfiles/bin/gh-reviewers"
# List PRs pending your review
alias ghr="~/personal/dotfiles/bin/gh-review"

alias v="nvim"
alias vi="nvim"
alias vim="nvim"

alias ..='cd ..'
alias dus='du -hs'
alias df='df -h'
alias brewu='mise -C ~/personal/dotfiles run update'

alias less='less -r'

alias gl='git log --graph --pretty=format:"%Cred%h%Creset -%C(yellow)%d%Creset %s %C(cyan)(%cr) %C(bold blue)<%an>%Creset" --abbrev-commit'
alias ga='git add -A'
alias gb='git branch'
alias gs='git status'
alias gc='git commit -S -m'
alias gd='git diff --color'
alias gce='git commit --allow-empty -m'
alias squash='git reset $(git merge-base master $(git rev-parse --abbrev-ref HEAD))'
alias squashm='git reset $(git merge-base main $(git rev-parse --abbrev-ref HEAD))'

alias :GoToFile="nvim +GoToFile"
alias :GoToCommand="nvim +GoToCommand"

alias catf='bat'
alias bathelp='bat --plain --language=help'
help() {
    "$@" --help 2>&1 | bathelp
}

alias be='bundle exec'
alias rcode='bundle exec rubocop --autocorrect --display-style-guide --extra-details --display-cop-names --parallel'

alias up='docker-compose up -d --remove-orphans'
alias down='docker-compose down -v --remove-orphans'

alias kubectx="kubectl-ctx"
alias kubens="kubectl-ns"

alias loc="tokei ."

# 1Password shell plugins (`op plugin init <cli>`, e.g. hcloud): the CLI gets
# its token from 1Password when it runs, never from a file on disk.
[ -f "$HOME/.config/op/plugins.sh" ] && source "$HOME/.config/op/plugins.sh"
