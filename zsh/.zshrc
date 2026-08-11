# clear last login message
clear

# prompt colors
autoload -U colors && colors
PS1="%F{2}%m: %F{6}%~%F{7}: "
LS_COLORS='di=1;33;41:'

# aliases
alias l='ls -la'

# open url
function o() {
  local url="$1"
  if [[ "$url" != http* ]]; then
    url="https://$url"
  fi
  open "$url"
}

# custom scripts
export PATH="$PATH:$HOME/scripts/"

# java
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
# postgresql
export PATH="/opt/homebrew/opt/postgresql@18/bin:$PATH"


# ── Completion system ─────────────────────────────────────────────────────────
autoload -Uz compinit && compinit

# Меню под строкой с переключением по Tab
zstyle ':completion:*' menu select
# Цвета в меню (ls-colors)
# zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' list-colors 'ma=0;7'
# Группировать варианты по категориям
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
# При нажатии стрелки вправо принимать одно слово из автодополнения
bindkey '^[[C' forward-word
# Игнорировать регистр при дополнении
zstyle ':completion:*' matcher-list 'm:{a-zA-ZабвгдеёжзийклмнопрстуфхцчшщъыьэюяАБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ}={A-Za-zАБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯабвгдеёжзийклмнопрстуфхцчшщъыьэюя}' 'r:|=*' 'l:|=* r:|=*'
# Игнорировать директории
zstyle ':completion:*' ignored-patterns \
  '.git' \
  'node_modules' \
  '.DS_Store' \
  'Music' \
  'Documents' \
  'Desktop'

# ── History ───────────────────────────────────────────────────────────────────
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS       # не дублировать одинаковые команды
setopt HIST_IGNORE_SPACE      # не сохранять команды с пробелом в начале
setopt SHARE_HISTORY          # синхронизировать историю между сессиями

# ── zsh-autosuggestions ───────────────────────────────────────────────────────
# Стратегия: предлагать из истории только команду без аргументов
_zsh_autosuggest_strategy_cmd_only() {
    local prefix="$1"
    local line
    fc -lrn -300 | while IFS= read -r line; do
        if [[ "$line" == "$prefix"* ]]; then
            REPLY="${line%% *}"
            return
        fi
    done
}

source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

ZSH_AUTOSUGGEST_STRATEGY=(cmd_only)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#707070"    # цвет подсказки
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=20              # не подсказывать для очень длинного ввода

# Принять подсказку целиком: → или Ctrl+F
bindkey '^ ' autosuggest-accept       # Ctrl+Space — принять
bindkey '^F' forward-word             # Ctrl+F — принять одно слово

# ── zsh-syntax-highlighting ───────────────────────────────────────────────────
# (должен быть последним source в файле)
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"