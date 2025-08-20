# All the default Omarchy aliases and functions
# (don't mess with these directly, just overwrite them here!)
source ~/.local/share/omarchy/default/bash/rc

# Add your own exports, aliases, and functions here.
# Set a custom prompt with the directory revealed (alternatively use https://starship.rs)
# PS1="\W \[\e]0;\w\a\]$PS1"
# PS1="\w \[\e]0;\w\a\]\n$PS1"
# PS1="\w \[\e]0;\w\a\]$PS1"

# export PATH="/usr/local/bin":$PATH
export PATH=$PATH:"$HOME/bin"

# ~/.bashrc
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init bash)"


# Enable ble.sh for inline autosuggestions (Arch Linux path)
# Make sure blesh is installed: yay -S blesh
[[ $- == *i* ]] && source /usr/share/blesh/ble.sh
ble-bind -f C-f 'ble/widget/accept-line-or-menu-complete'

export EDITOR="nvim"

#####################
# fzf configuration #
#####################

# ---- FZF -----
# Set up fzf key bindings and fuzzy completion
eval "$(fzf --bash)"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
    cd)           fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
    export|unset) fzf --preview "eval 'echo ${}'"         "$@" ;;
    ssh)          fzf --preview 'dig {}'                   "$@" ;;
    *)            fzf --preview "$show_file_or_dir_preview" "$@" ;;
  esac
}

fzf_full_view() {
    fzf --style full \
	--preview 'fzf-preview.sh {}' --bind 'focus:transform-header:file --brief {}'
}

fzf_find_in_file() {
    if [ ! "$#" -gt 0 ]; then echo "Need a string to search for!"; return 1; fi
    local file
    file="$(rga --max-count=1 --ignore-case --files-with-matches --no-messages "$*" | fzf-tmux +m --preview="rga \
    --ignore-case --pretty --context 10 '"$*"' {}")" && echo "opening $file" && open "$file" || return 1;
}
fzf_find_edit() {
    local file=$(
      # fzf --query="$1" --no-multi --select-1 --exit-0 \
      #     --preview 'bat --color=always --line-range :500 {}'
      fzf --style full \
	  --preview 'fzf-preview.sh {}' --bind 'focus:transform-header:file --brief {}'
      )
    if [[ -n $file ]]; then
        $EDITOR "$file"
    fi
}
fzf_change_directory_to_file() {
    local file=$(
      # fzf --query="$1" --no-multi --select-1 --exit-0 \
      #     --preview 'bat --color=always --line-range :500 {}'
      fzf --style full \
  	  --preview 'fzf-preview.sh {}' --bind 'focus:transform-header:file --brief {}'
    )
    if [[ -n $file ]]; then
	local dir=$(dirname "$file")
	cd "$dir" || return
	ycd || return
    fi
}
fzf_change_directory() {
    local directory=$(
      fd -H --type d | \
      fzf --query="$1" --no-multi --select-1 --exit-0 \
          --preview 'tree -C {} | head -100'
      )
    if [[ -n $directory ]]; then
        cd "$directory"
    fi
}
fzf_help() {
    echo "Available commands:"
    echo "  fif  <pattern>		- Search for a word in files recursively and open the file"
    echo "  ffe  <enter> <pattern>	- Find a file by name and edit with nvim"
    echo "  ffcd <enter> <pattern>	- Find a file by name and ycd into it"
    echo "  fcd  <pattern>		- Find a file by name and cd to the file"
    echo "  ffv				- View all the files under the current folder"
}

# find the given word and open with the default program : requires arguement
alias fif='fzf_find_in_file'
# find the given folder name and open with neovim : no arguement required
alias ffe='fzf_find_edit'
# find the file and ycd to the folder
alias ffcd='fzf_change_directory_to_file'
# change the folder with the word given later : no arguement required
alias fcd='fzf_change_directory'
# fzf full view
alias ffv='fzf_full_view'
# show all the available fzf customized functions
alias fzh='fzf_help'

# ---- Eza (better ls) -----
alias ls="eza -la --group-directories-first \
	  --color=always --long --git --no-filesize --icons=always --no-time --no-user --no-permissions"


#########
# Alias #
#########
alias sb="source ~/.bashrc"
alias nh="nvim ~/.bash_history"
alias nt="nvim ~/.tmux.conf"
alias nb="nvim ~/.bashrc"

function ycd() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# ---- Zoxide (better cd) ----
eval "$(zoxide init bash)"
alias cd="z"
