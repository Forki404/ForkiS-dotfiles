if status is-interactive
    # Commands to run in interactive sessions can go here
end

# line spacing
function add_space --on-event fish_postexec
        echo
end

# alias


alias tgws='./Рабочий\ стол/TgWsProxy_linux_amd64 </dev/null>/dev/null 2>&1 & disown'
alias c='clear'
alias home='cd ~'
alias desk='cd Рабочий\ стол'
alias sysupd='sudo pacman -Syu'
alias ff='fastfetch'
alias mkvenv='python3 -m venv .venv'
alias av='source .venv/bin/activate.fish'
alias wcc='warp-cli connect'
alias wcd='warp-cli disconnect'
alias wcs='warp-cli status'
alias olghr='xdg-open https://github.com/$USER/project'
# alias tgtwink='/home/$USER/Документы/TgTwink/Telegram -workdir /home/$USER/Документы/TgTwink/.tdata'
set -gx PATH /home/$USER/.opencode/bin $PATH

