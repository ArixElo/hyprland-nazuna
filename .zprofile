# Gentoo's /etc/zsh/zprofile resets PATH from /etc/profile.env for login shells,
# which runs after ~/.zshenv, so re-apply the user PATH additions here.
source ~/.zshenv
