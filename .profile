#setfont /usr/share/fonts/spleen/spleen-12x24.pcf.gz
mail -H
alias npm="pnpm"

if [[ -o login ]] && ! pgrep -x "kmonad" > /dev/null; then
    nohup kmonad "$HOME/.config/kmonad/omen16.kbd" >/dev/null 2>&1 &
fi
