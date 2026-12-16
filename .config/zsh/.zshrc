# main zsh settings. env in ~/.zprofile
# read second

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

# source global shell alias & variables files
[ -f "$XDG_CONFIG_HOME/shell/alias" ] && source "$XDG_CONFIG_HOME/shell/alias"
[ -f "$XDG_CONFIG_HOME/shell/vars" ] && source "$XDG_CONFIG_HOME/shell/vars"

# load modules
zmodload zsh/complist
autoload -U compinit && compinit
autoload -U colors && colors
# autoload -U tetris # main attraction of zsh, obviously


# cmp opts
zstyle ':completion:*' menu select # tab opens cmp menu
zstyle ':completion:*' special-dirs true # force . and .. to show in cmp menu
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} ma=0\;33 # colorize cmp menu
zstyle ':completion:*' file-list true # more detailed list
zstyle ':completion:*' squeeze-slashes false # explicit disable to allow /*/ expansion

# main opts
setopt PROMPT_SUBST # Execute function inside prompt with single quotes ''
setopt append_history inc_append_history share_history # better history
# on exit, history appends rather than overwrites; history is appended as soon as cmds executed; history shared across sessions
setopt auto_menu menu_complete # autocmp first menu match
setopt autocd # type a dir to cd
setopt auto_param_slash # when a dir is completed, add a / instead of a trailing space
setopt no_case_glob no_case_match # make cmp case insensitive
setopt globdots # include dotfiles
setopt extended_glob # match ~ # ^
setopt interactive_comments # allow comments in shell
unsetopt prompt_sp # don't autoclean blanklines
stty stop undef # disable accidental ctrl s

## Histórico
HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE="$XDG_STATE_HOME/zsh/history"
[[ -d "$XDG_STATE_HOME/zsh" ]] || mkdir -p "$XDG_STATE_HOME/zsh"

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST

setopt SHARE_HISTORY         # Importa e exporta comandos em tempo real entre terminais
setopt EXTENDED_HISTORY

# fzf setup
source <(fzf --zsh) # allow for fzf history widget

customClear() {
	clear
	showBanner
	printf	"\033[A"
        zle redisplay
}

zle -N customClear

# binds
bindkey "^l" customClear
# bindkey "^a" beginning-of-line
# bindkey "^e" end-of-line
# bindkey "^k" kill-line
bindkey "^[[1;5D" backward-word
bindkey "^[[1;5C" forward-word
# bindkey "^H" backward-kill-word
# ctrl J & K for going up and down in prev commands
# bindkey "^J" history-search-forward
# bindkey "^K" history-search-backward
bindkey '^R' fzf-history-widget
bindkey '^[[Z' reverse-menu-complete # shift+tab to go backwards


# open fff file manager with ctrl f
# openfff() {
#  fff <$TTY
#  zle redisplay
#}
#zle -N openfff
#bindkey '^f' openfff

getBranch() {
    local b=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [[ -n "$b" ]]; then
        echo -e " ${b} "
    fi
}

showBanner() {

	# echo -e "${NEWLINE}\033[48;2;46;52;64;38;2;216;222;233m $SHELL \033[0m\033[48;2;59;66;82;38;2;216;222;233m $(uptime -p | cut -c 4-) \033[0m\033[48;2;76;86;106;38;2;216;222;233m $(uname -r) \>
	# echo -e "${NEWLINE}\x1b[38;5;137m\x1b[48;5;0m it's$(date +%_H:%M%P) \x1b[38;5;180m\x1b[48;5;0m $(uptime -p | cut -c 4-) \x1b[38;5;223m\x1b[48;5;0m $(uname -r) \033[0m" # warmer theme
	# echo -e "${NEWLINE}\x1b[38;5;137m\x1b[48;5;0m it's$(print -P '%D{%_H:%M%P}\n') \x1b[38;5;180m\x1b[48;5;0m $(uptime -p | cut -c 4-) \x1b[38;5;223m\x1b[48;5;0m $(uname -r) \033[0m" # curre>
	echo -e "${NEWLINE}\x1b[38;5;137m\x1b[48;5;0m $SHELL \x1b[38;5;180m\x1b[48;5;0m $(uptime -p | cut -c 4-) \x1b[38;5;223m\x1b[48;5;0m $(uname -r) \033[0m" # current without its
}

change_prompt() {
    PROMPT='${NEWLINE}%f%k❯ '

    zle reset-prompt
}

zle -N zle-line-finish change_prompt

precmd() {
	# set up prompt
	PROMPT='${NEWLINE}%K{#2E3440}%F{#E5E9F0} $(date +%_H:%M%P) %K{#3b4252}%F{#ECEFF4} %n %K{#4c566a} %4~ %K{#d8dee9}%F{#2e3440}$( getBranch )%f%k ❯ ' # nord theme
	# PROMPT="${NEWLINE}%K{#32302f}%F{#d5c4a1} $0 %K{#3c3836}%F{#d5c4a1} %n %K{#504945} %4~ %f%k ❯ " # warmer theme
	# PROMPT="${NEWLINE}%K{$COL0}%F{$COL1} $(date +%_H:%M%P) %K{$COL0}%F{$COL2} %n %K{$COL3} %4~ %f%k ❯ " # pywal colors, from postrun script
}

NEWLINE=$'\n'

showBanner

# autosuggestions
# requires zsh-autosuggestions
# source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# syntax highlighting
# requires zsh-syntax-highlighting package
# source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh # arch, I think
# system clipboard for ZLE vi mode (Wayland)
export ZSH_SYSTEM_CLIPBOARD_USE_WL_CLIPBOARD='true'
source "$HOMEBREW_PREFIX/share/zsh-system-clipboard/zsh-system-clipboard.zsh"

source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
