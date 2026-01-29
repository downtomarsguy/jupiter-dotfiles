function fish_prompt
    set_color blue --bold
    printf "┌─["

    set_color green --bold
    printf "%s" $USER

    set_color blue --bold
    printf "@"

    set_color cyan
    printf "%s" (hostname | cut -d . -f 1)

    set_color blue --bold
    printf "] - ["

    set_color white --bold
    printf "%s" (string replace -r "^$HOME" "~" (pwd))

    set_color blue --bold
    printf "] - ["

    set_color yellow
    printf "%d" (history | count)

    set_color blue --bold
    printf "]\n"

    printf "└─["

    set_color magenta --bold
    printf "∫"

    set_color blue --bold
    printf "] "

    set_color normal
end
