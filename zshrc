# ==============================================================================
# ИСТОРИЯ КОМАНД
# ==============================================================================
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# ==============================================================================
# АВТОДОПОЛНЕНИЕ И НАВИГАЦИЯ
# ==============================================================================
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line
bindkey "^[[3~" delete-char
bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# ==============================================================================
# ВНЕШНИЙ ВИД (CATPPUCCIN)
# ==============================================================================
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats ' (%b)'
setopt PROMPT_SUBST

PROMPT="%F{#cba6f7}%f %F{#89b4fa}%1~%f %(?.%F{#a6e3a1}.%F{#f38ba8})❯%f "

# ==============================================================================
# АЛИАСЫ
# ==============================================================================
alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias grep='grep --color=auto'
alias emerge-sync='sudo emerge --sync && sudo emerge -avuDN @world'

# ==============================================================================
# ПЛАГИНЫ (ПОДСВЕТКА И АВТОПОДСКАЗКИ)
# ==============================================================================
if [ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6c7086'
fi

if [ -f /usr/share/zsh/site-functions/zsh-syntax-highlighting.zsh ]; then
    source /usr/share/zsh/site-functions/zsh-syntax-highlighting.zsh
fi
alias music='mpv --no-video --shuffle ~/Music/*'
export PATH="$HOME/.local/bin:$PATH"
alias aafire='DISPLAY="" aafire'
