# main zsh settings. env in ~/.zprofile
# read second

# Source homebrew things
[[ -z "$HOMEBREW_PREFIX" ]] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

# source global shell alias & variables files
[ -f "$XDG_CONFIG_HOME/shell/alias" ] && source "$XDG_CONFIG_HOME/shell/alias"
[ -f "$XDG_CONFIG_HOME/shell/vars" ] && source "$XDG_CONFIG_HOME/shell/vars"

# load modules
zmodload zsh/complist
autoload -U compinit && compinit -C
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

# because suse's uptime is not the same as other distros
custom-uptime() {
	s=$(cut -d. -f1 /proc/uptime)

	d=$((s / 86400)); s=$((s % 86400))
	h=$((s / 3600));  s=$((s % 3600))
	m=$((s / 60))

	out=""
	if [ "$d" -gt 0 ]; then
		out="$out$d day"
		if [ "$d" -ne 1 ]; then
			out="${out}s"
		fi
		out="$out, "
	fi

	if [ "$h" -gt 0 ]; then
		out="$out$h hour"
		if [ "$h" -ne 1 ]; then
			out="${out}s"
		fi
		out="$out, "
	fi

	if [ "$m" -gt 0 ] || [ -z "$out" ]; then
		out="$out$m min"
		if [ "$m" -ne 1 ]; then
			out="${out}s"
		fi
	else
		out=${out%, }
	fi

	echo "up $out"
}

NEWLINE=$'\n'

# Helpers de cor (truecolor)
bg() { printf '\x1b[48;2;%d;%d;%dm' 0x${1:1:2} 0x${1:3:2} 0x${1:5:2}; }
fg() { printf '\x1b[38;2;%d;%d;%dm' 0x${1:1:2} 0x${1:3:2} 0x${1:5:2}; }

BOLD='\x1b[1m'
RESET='\033[0m'

# Azul-cinza (Nord)
BLUE_DARK='#2e3440'
BLUE_MID='#3b4252'
BLUE_LIGHT='#4c566a'
BLUE_FG='#d8dee9'
NORD_FG_0='#E5E9F0'
NORD_FG_1='#ECEFF4'

# Bread
BEIGE_1='#d7af5f'   # 137
BEIGE_2='#d7af87'   # 180
BEIGE_3='#ffd7af'   # 223

# Preto e marrom escuro
BLACK='#000000'
BROWN_DARK='#131209'  # 19;18;9

# Bread Darker (para o banner)
BANNER_BG_1='#947352'  # 148;115;82
BANNER_BG_2='#bd9b79'  # 189;155;121
BANNER_BG_3='#e1bf9c'  # 225;191;156

# Banner
showBanner() {
	local os_id
	os_id=$(grep "^ID=" /etc/os-release | sed "s/^ID=//g" | tr -d '"')
	local uptime
	uptime=$(custom-uptime)

	echo -e "${NEWLINE}${BOLD}$(fg "$BLACK")$(bg "$BANNER_BG_1") $SHELL $(fg "$BLACK")$(bg "$BANNER_BG_2") ${uptime} $(fg "$BLACK")$(bg "$BANNER_BG_3") ${os_id} ${RESET}"
}

# Banner azul-cinza (Nord)
# 	echo -e "${NEWLINE}${BOLD}$(fg "$BLUE_FG")$(bg "$BLUE_DARK") $SHELL $(fg "$BLUE_FG")$(bg "$BLUE_MID") $(custom-uptime) $(fg "$BLUE_FG")$(bg "$BLUE_LIGHT") $(uname -r)${RESET}"

# Banner Bread, fundo preto
# echo -e "${NEWLINE}${BOLD}$(fg "$BEIGE_1")$(bg "$BLACK") $SHELL $(fg "$BEIGE_2")$(bg "$BLACK") $(custom-uptime) $(fg "$BEIGE_3")$(bg "$BLACK") $(uname -r)${RESET}"

# Banner Bread (cores no fundo e texto preto)
# echo -e "${NEWLINE}${BOLD}$(fg "$BROWN_DARK")$(bg "$BEIGE_1") $SHELL $(fg "$BROWN_DARK")$(bg "$BEIGE_2") $(custom-uptime) $(fg "$BROWN_DARK")$(bg "$BEIGE_3") $(uname -r)${RESET}"

# Prompt
change_prompt() {
	PROMPT='${NEWLINE}%f%k❯ '
	zle reset-prompt
}
zle -N zle-line-finish change_prompt

getBranch() {
    local b=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [[ -n "$b" ]]; then
        echo -e " ${b} "
    fi
}

getVenv() {
	local env_name=""
	if [[ -n "$VIRTUAL_ENV" ]]; then
		env_name="${VIRTUAL_ENV:t}"
	fi
	[[ -n "$env_name" ]] && echo "| (${env_name}) "
}

precmd() {
	local date=$(date +%_H:%M)

	PROMPT="${NEWLINE}%B%K{${BLUE_DARK}}%F{${NORD_FG_0}} ${date} %K{${BLUE_MID}}%F{${NORD_FG_1}} %n %K{${BLUE_LIGHT}} %4~ %K{${BLUE_FG}}%F{${BLUE_DARK}}$(getBranch)$(getVenv)%f%k%F{${NORD_FG_0}} ❯ "

#	PROMPT="${NEWLINE}%B%K{${BLUE_DARK}}%F{${NORD_FG_0}} ${date} %K{${BLUE_MID}}%F{${NORD_FG_1}} %n %K{${BLUE_LIGHT}} %4~ %K{${BLUE_FG}}%F{${BLUE_DARK}}$(getBranch)%f%k%K{#a3be8c}%F{#2e3440}$(getVenv)%f%k ❯ "

	# PROMPT="${NEWLINE}$B%K{#32302f}%F{#d5c4a1} $0 %K{#3c3836}%F{#d5c4a1} %n %K{#504945} %4~ %f%k ❯ "
	# PROMPT="${NEWLINE}$B%K{$COL0}%F{$COL1} ${date} %K{$COL0}%F{$COL2} %n %K{$COL3} %4~ %f%k ❯ "
}

showBanner

# autosuggestions
# requires zsh-autosuggestions
# source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh

# syntax highlighting
# requires zsh-syntax-highlighting package
# source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh # arch, I think
# system clipboard for ZLE vi mode (Wayland)
# export ZSH_SYSTEM_CLIPBOARD_USE_WL_CLIPBOARD='true'
# source "$HOMEBREW_PREFIX/share/zsh-system-clipboard/zsh-system-clipboard.zsh"

source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
