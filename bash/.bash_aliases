alias ap="ansible-playbook"
alias c="claude"
alias cr="claude remote-control"
alias d="docker"
alias dc="docker compose"
alias grep="grep --color=auto -i"
alias k="kubectl"
alias q="cd ~/git"
alias tf="terraform"

# bare `gh` shows auth status instead of the help overview
gh() {
  if [ $# -eq 0 ]; then
    command gh auth status
  else
    command gh "$@"
  fi
}
