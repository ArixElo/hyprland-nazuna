if [ -f ~/.aliases ]; then
        . ~/.aliases
fi

# Setup command line history.
# Don't export these, otherwise other shells (bash) will try to use same HISTFILE.
SAVEHIST=10000000
HISTSIZE=10000000
HISTFILE=$HOME/.config/zsh/history


# Setup prompt.
autoload -U colors && colors # Enable colors
stty stop undef # Disable ctrl-s to freeze terminal.
unsetopt PROMPT_SP # Disable empty line before first prompt (BlackBox bug?)


echo -ne '\e[5 q' # Use beam shape cursor on startup.
preexec() { echo -ne '\e[5 q' ;} # Use beam shape cursor for each new prompt.

unsetopt equals

# Set zsh options.
setopt autocd globdots interactive_comments prompt_subst
setopt HIST_IGNORE_ALL_DUPS SHARE_HISTORY HIST_REDUCE_BLANKS

# Load plugins
# zsh-autocomplete runs compinit itself, so it goes first and compinit is not called here.
source /usr/share/zsh/site-functions/zsh-autocomplete/zsh-autocomplete.plugin.zsh
source /usr/share/zsh/site-functions/zsh-autosuggestions.zsh
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# Arix's values
# PATH additions live in ~/.zshenv
alias cd='z'
export OMA_CONFIG=~/.config

# Show fastfetch only in a top-level terminal, not in nested shells or editor terminals.
if [[ $SHLVL -eq 1 && -z $NVIM && $TERM_PROGRAM != vscode ]]; then
    fastfetch
fi

# Gentoo functions
accept() {
sudo nano "/etc/portage/package.accept_keywords/$1"
}

use() {
sudo nano "/etc/portage/package.use/$1"
}

merge() {
sudo emerge --ask "$@"
}

# Must stay last: highlights everything defined above.
source /usr/share/zsh/site-functions/zsh-syntax-highlighting.zsh
