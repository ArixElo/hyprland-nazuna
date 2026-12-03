# PATH additions for every zsh (interactive or not).
# typeset -U keeps entries unique when this file is sourced more than once.
typeset -U path PATH
path=("$HOME/.opencode/bin" "$HOME/.cargo/bin" $path)
export PATH
