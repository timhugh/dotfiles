# Emacs cheatsheet

## Cursor movement

`c-n` / `c-p`: next (down) / prev (up)
`c-f` / `c-b`: forward (right) / backward (left)
`m-f` / `m-b`: word forward / word backward
`c-a` / `c-e`: start / end of line
`m-a` / `m-e`: start / end of sentence
`c-spc`: start mark

## Viewport

`c-v` / `m-v`: page down / up
`c-l`: cursor middle / top / bottom
`m-<` / `m->`: begin / end document

## Splits

`c-x 1`: kill other windows
`c-x 2`: horizontal split
`c-x 3`: vertical split

## Editing

`bksp` / `c-d`: backspace / delete
`m-bksp` / `m-d`: backspace / delete word
`c-k` / `m-k`: kill line / kill sentence
`c-w`: delete to mark
`c-y` / `m-y`: paste / cycle paste

## Ops

`c-u <N>`: repeat next command N times
`c-g`: cancel
`c-x c-f`: find file
`c-x c-s`: save file
`c-x c-c`: quit
`c-x c-b`: list buffers
`c-x b`: open buffer by name

## Extended commands

`m-x`: extended command prompt
`tab`: long completion
`space`: fast completion
`replace-string`: substitute
`recover-this-file`: recover from `#file#`