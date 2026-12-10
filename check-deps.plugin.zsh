#!/usr/bin/env zsh
# Standarized $0 handling, following:
# https://zdharma-continuum.github.io/Zsh-100-Commits-Club/Zsh-Plugin-Standard.html
0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

typeset -ga DEPENDENCES_ARCH
typeset -ga DEPENDENCES_DEBIAN
typeset -ga DEPENDENCES_BREW
typeset -ga DEPENDENCES_NPM
typeset -ga DEPENDENCES_PIP

autoload -Uz get_package_if_need gen_install_msg check-deps 
