# oh-my-zsh (pkgs.oh-my-zsh via home.packages; $ZSH set in configuration.nix's
# environment.sessionVariables).
ZSH_THEME="norm"
plugins=(git)

# zsh-completions: extra completion definitions, must be in fpath before compinit.
fpath+=("$ZSH_COMPLETIONS_FPATH")

source "$ZSH/oh-my-zsh.sh"

# Override the "norm" theme's colors: blue + purple instead of yellow/green.
PROMPT='%{$fg[blue]%}λ %m %{$fg[magenta]%}%c %{$fg[blue]%}→ $(git_prompt_info)$(hg_prompt_info)%{$reset_color%}'
ZSH_THEME_GIT_PROMPT_PREFIX="λ %{$fg[blue]%}git %{$fg[magenta]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$fg[blue]%} → %{$reset_color%}"

# zsh-autosuggestions: command suggestions as you type.
source "$ZSH_AUTOSUGGESTIONS"

# zsh-syntax-highlighting: must be sourced last.
source "$ZSH_SYNTAX_HIGHLIGHTING"

fastfetch
