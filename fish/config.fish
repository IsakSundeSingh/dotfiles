# quick aliases
alias gst "git status"
alias .. "cd .."
alias ... "cd ../.."
alias .... "cd ../../.."
alias ..... "cd ../../../.."

# language
set -gx LC_ALL en_US.UTF-8
set -gx LANG en_US.UTF-8
set -gx LANGUAGE en_US.UTF-8

# editors and pager options
set -gx VISUAL hx
set -gx EDITOR hx
set -gx PAGER less
set -gx BAT_THEME TwoDark
set -gx SSH_KEY_PATH $HOME/.ssh/rsa_id

# Parallel make, use all available cores
set -gx MAKEFLAGS -j(sysctl -n hw.ncpu)

# Don't feel like I need those bytecode files
set -gx PYTHONDONTWRITEBYTECODE pythonplz

# Less flags:
#  F - Quit if one screen
#  R - Raw control chars (for color)
#  E - Quit at EOF
#  S - Chop long lines
#  X - No termcap init, prevents clearing of screen before starting less
set -gx LESS FRESX

# Install Homebrew casks in the user's home dir
set -gx HOMEBREW_CASK_OPTS "--appdir=~/Applications"

# Only add missing entries, never reset PATH: a shell started inside a Nix dev shell
# must keep the paths it inherited in front. Missing directories are skipped.
fish_add_path --global --path \
    /opt/homebrew/bin \
    /opt/homebrew/sbin \
    /opt/homebrew/opt/git/bin \
    $HOME/.sdkman/candidates/maven/current/bin \
    $HOME/.sdkman/candidates/java/current/bin \
    $HOME/.sdkman/candidates/kotlin/current/bin
# nix-daemon.fish (sourced from conf.d) bails out when __ETC_PROFILE_NIX_SOURCED is inherited,
# e.g. when Ghostty was launched from a shell, so add Nix's paths here as well
fish_add_path --global --path $HOME/.nix-profile/bin /nix/var/nix/profiles/default/bin
fish_add_path --global --path --append \
    $HOME/.local/bin \
    $HOME/.cargo/bin \
    $HOME/.dotnet/tools \
    /usr/local/share/dotnet \
    $HOME/.local/bin/netcoredbg \
    /opt/homebrew/opt/dotnet@8/bin \
    /Applications/Ghostty.app/Contents/MacOS

# dotnet root required for some dotnet tools
set -gx DOTNET_ROOT /usr/local/share/dotnet

# init starship prompt
starship init fish | source

# Init atuin shell history
atuin init fish --disable-up-arrow | source

# Use eza when typing ls if it is installed
if test -e $HOME/.cargo/bin/eza; or test -e /usr/bin/eza; or test -e /opt/homebrew/bin/eza
    abbr -a -g l eza
    abbr -a -g ls eza
    abbr -a -g ll "eza -l"
    abbr -a -g lll "eza -la"
    abbr -a -g tree "eza --tree --sort=size --long --color-scale --no-permissions --no-user --no-time --level=3"
end

# Search git diffs for the following phrase and print the author, date and hash of the commits containing it (with colors)
abbr -a -g gits 'git log --format="%C(cyan)%an - %Creset%as (%C(yellow)%h%Creset)" -i -S'

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "/Users/isak/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

zoxide init fish | source

# direnv loads flake dev shells (`use flake`) on cd, putting their paths in front of mise's
if type -q direnv
    direnv hook fish | source
end

# Inside a Nix dev shell the flake owns the toolchain, so keep mise out of PATH
if not set -q IN_NIX_SHELL
    mise activate fish | source
end
