
while read -l line
    dotfiles add "$line"
end < list.md
