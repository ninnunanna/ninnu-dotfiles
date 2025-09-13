if status is-interactive
    # Commands to run in interactive sessions can go here
    abbr -a r ranger
    abbr -a j joshuto
    abbr -a n nvim
    abbr -a pm sudo pacman -Syu
    abbr -a c clear
    abbr -a py source $HOME/project/python/python/bin/activate.fish
    abbr -a t tmux
    abbr -a gs git status
    abbr -a gb git branch
    abbr -a gl git log --oneline --graph --decorate --all
    abbr -a v "mpvpaper -vs -o '--loop --no-audio video-sync=display-vdrop hwdec=auto panscan=1.0' '*' '/home/xy/Pictures/wpp/3533272074/芙宁娜furina.mp4' -f"

    set -g fish_key_bindings fish_vi_key_bindings
end

