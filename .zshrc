# Prevent duplicate PATH entries
typeset -U path PATH

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
#   source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
#ZSH_THEME="jonathan"
ZSH_THEME="powerlevel10k/powerlevel10k"
# ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Choose one of `code`, `code-insiders`, `codium`, or `cursor`.
# The following line makes the plugin open VS Code Insiders.
# Invalid entries are ignored and no aliases are added.
VSCODE=code

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
	docker
    command-not-found
    zsh-autosuggestions
    zsh-syntax-highlighting
    history 
    vscode
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"
export PATH="/opt/homebrew/bin:$PATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.zsh_aliases, instead of adding them here directly.

if [ -f ~/.zsh_aliases ]; then
    . ~/.zsh_aliases
fi

# Commands definitions.
# You may want to pu all your custom commands into a separate file like
# ~/.zsh_commands, instead of adding them here directly.

if [ -f ~/.zsh_commands ]; then
	. ~/.zsh_commands
fi

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# zoxide ##################################################
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
fi


# Set up fzf key bindings and fuzzy completion
# ~/.fzf.zsh (git install) adds ~/.fzf/bin to PATH and loads fzf itself;
# otherwise load it directly if fzf is installed another way (apt, brew)
if [ -f ~/.fzf.zsh ]; then
    source ~/.fzf.zsh
elif command -v fzf &> /dev/null; then
    source <(fzf --zsh)
fi


# yazi ####################################################
# Use 'yy' instead of 'yazi' to cd into the last directory on exit
if command -v yazi &> /dev/null; then
    function yy() {
        local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
        yazi "$@" --cwd-file="$tmp"
        if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
            cd -- "$cwd"
        fi
        rm -f -- "$tmp"
    }
fi


# Added by LM Studio CLI tool (lms) #######################
export PATH="$PATH:/home/plamen/.lmstudio/bin"


# Added NVM ###############################################
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion


# kilo
export PATH=~/.kilo/bin:$PATH

# cline
export PATH=~/.npm-global/bin:$PATH


# opencode ################################################
export PATH=~/.opencode/bin:$PATH

if command -v opencode &> /dev/null; then
    source <(opencode --completions zsh)
fi


# Unity CLI (macOS only)
if [[ "$OSTYPE" == darwin* && -f "$HOME/.unity/env" ]]; then
    source "$HOME/.unity/env"
fi

# User-local executables (Linux / macOS)
if [[ -d "$HOME/.local/bin" ]]; then
    path=("$HOME/.local/bin" ${path:#"$HOME/.local/bin"})
fi


# On-demand local TTS using Piper
speak() {
  local model="$HOME/.local/share/piper-voices/en_US-lessac-medium.onnx"
  local bin="$HOME/.local/bin/piper-tts"

  # Stop playback if "speak stop" is passed
  if [[ "$1" == "stop" ]]; then
    pkill -f "piper-tts" 2>/dev/null
    return 0
  fi

  # Stop any currently playing speech before starting new audio
  pkill -f "piper-tts" 2>/dev/null

  if [[ $# -gt 0 ]]; then
    # Read text passed as arguments: speak "Hello world"
    print -r -- "$*" | "$bin" --model "$model" --output_raw 2>/dev/null | aplay -r 22050 -f S16_LE -t raw - >/dev/null 2>&1 &!
  elif [[ ! -t 0 ]]; then
    # Read piped stdin: cat notes.txt | speak
    "$bin" --model "$model" --output_raw 2>/dev/null | aplay -r 22050 -f S16_LE -t raw - >/dev/null 2>&1 &!
  else
    # No args and no pipe -> read X11 clipboard on demand: speak
    xclip -o -selection clipboard 2>/dev/null | "$bin" --model "$model" --output_raw 2>/dev/null | aplay -r 22050 -f S16_LE -t raw - >/dev/null 2>&1 &!
  fi
}
