# Kitty cheatsheet

The main key is **Alt** (`kitty_mod alt` in `kitty.conf`).

An OS window holds tabs, and a tab holds kitty windows (the splits).

## Windows

| Key | Action |
|---|---|
| Alt-Enter | new window |
| Alt-D | close window (asks first if a program is running) |
| Alt-J | next window |
| Alt-K | previous window |
| Alt-F7 | pick a window by number |
| Alt-F8 | swap with another window |
| Alt-` | move window to the top |
| Alt-Up / Alt-Down / Alt-Left / Alt-Right | resize: move the bar next to the window that way |
| Alt-R | resize mode (follow the on-screen keys, Esc to leave) |

The current window has a green box and bright text, the others have a grey box and faded text
(`draw_minimal_borders` and `inactive_text_alpha` in `kitty.conf`).

## Layouts

| Key | Action |
|---|---|
| Alt-M | maximize the current window, again to show them all |
| Alt-L | next layout |

They cycle in this order, starting with fat:

| Layout | Looks like |
|---|---|
| fat | one wide window on top, the rest side by side below |
| grid | even grid |
| horizontal | all side by side |
| splits | free-form splits |
| stack | one window at a time, full size (Alt-M toggles it) |
| tall | one tall window on the left, the rest stacked on the right |
| vertical | all stacked top to bottom |

## Tabs

| Key | Action |
|---|---|
| Alt-T, Alt-N | new tab |
| Alt-Q | close tab |
| Alt-1 ... Alt-9, Alt-0 | go to tab 1 to 10 |
| Ctrl-Alt-J, Ctrl-Tab | next tab |
| Ctrl-Alt-K, Ctrl-Shift-Tab | previous tab |
| Alt-. / Alt-, | move tab forward / backward |
| Alt-Shift-T | rename tab |

## Scroll, copy, font

| Key | Action |
|---|---|
| select text | copies it (Shift-drag inside vim) |
| Shift-Insert, middle-click, Alt-V | paste |
| Alt-C | copy |
| Alt-PageUp / Alt-PageDown | scroll one page |
| Alt-Home / Alt-End | scroll to top / bottom |
| Alt-Z / Alt-X | jump to previous / next prompt |
| Alt-H | open the scrollback in a pager |
| Alt-G | open the last command's output in a pager |
| Alt-= / Alt-- | bigger / smaller font |
| Alt-Backspace | reset font size |
| Alt-E | open a URL using the keyboard |

## Links and images

| Key | Action |
|---|---|
| click a link | open it (images show in the terminal, Enter or Esc closes) |
| Alt-click | same, also inside programs that take the mouse (so does Ctrl-Shift-click) |
| Alt-P then Y | label every `ls` link on screen, type a label to open it |
| `kitten icat pic.png` | show an image |

## Config

| Key | Action |
|---|---|
| Alt-F5 | reload `kitty.conf` |
| Alt-F11 | toggle fullscreen |
| Alt-F1 | kitty docs |

To change a key: edit `kitty.conf` in this repo, run `make dev` (it reloads kitty for you).

## Left alone for the terminal

Kitty does not take these, so they work as usual.

| Key | Action |
|---|---|
| Alt-F / Alt-B | bash: forward / back one word |
| Ctrl-W then j / k | vim: move to the split below / above |
| Ctrl-C, Ctrl-Z, Ctrl-R | bash: interrupt, suspend, search history |
| Alt-W, Alt-[, Alt-] | unmapped in kitty, passed to the program |

Kitty does take Alt-D, which is "delete next word" in bash.
