if has("unix")
    " for Linux
else
    " for Windows
endif

" Ubuntu in Windows Linux Subsystem Change
"set clipboard+=unnamedplus

" Statusline
set laststatus=2            " Show statusline always (default: only show when two files are open in the buffer)
set statusline=%f           " Show file name
set statusline+=\ [%{&fo}]  " Show formatting options

set showmatch   "Highlight matching braces
set number      "Line numbers
set mouse=a     "Allow mouse interaction
set cmdheight=2 "Command window: 2 lines high
"set noruler     "Remove blinking cursor

set backspace=indent,eol,start

set tabstop=4       "Tab indents 4 spaces
set softtabstop=4   "Important: Also lets you backspace 4 characters
set shiftwidth=4    "Amount of spaces for > (shift right) or < (shift left)
set expandtab       "Convert tabs to spaces
set autoindent      "Auto indent when entering new line, etc.

set ignorecase  "Works together with smartcase, see next line.
set smartcase   "If a capital is used, match case, only if ignore case is set first

set incsearch   "Search while typing
"set hlsearch   "Turns on search highlighting
"set nohlsearch "Turns off search highlighting

autocmd FileType gitcommit setl tw=72   "Set max commit line length when rebasing, amend commit, or commit without message

" Purpose: If the line is wrapped, move down into the wrapped text
" So one visual line: from line 1 to line 1 (wrapped)
" Instead of: from line 1 to line 2 (no matter what)
nnoremap j gj
nnoremap k gk
set iskeyword-=_    "Don't recognize underscore as a word, so w and b break on it
set iskeyword-=\

" See salt states for automatic undo directory creation
" https://github.com/revainisdead/saltstates/blob/master/vim/init.sls
set undofile
set history=50     "Keep 50 lines of command line history
set undodir=~/.vim/undo

" For if Ctrl-W is bound to something else while in vim
" Ctrl-j: move down a split pane
" nnoremap <C-J> <C-W><C-J>
" Ctrl-j: move up a split pane
" nnoremap: <C-K> <C-W><C-K>

" Turn off vim error sounds in Windows (no visual bell)
:set novb
" Turn off vim blinking cursor
:set gcr+=a:blinkon0        " no work
:set guicursor+=a:blinkon0  " no work

" Functions
"     Note: Use Ctrl-W + z (aka. <c-w>z)
fun! CMD(cmd)
    silent! exe "noautocmd botright pedit ".a:cmd
    noautocmd wincmd P
    set buftype=nofile
    exe "noautocmd r! ".a:cmd
    noautocmd wincmd p
endfun
com! -nargs=1 CMD :call CMD("<args>")

" Show filename in terminal title instead of directory
let &titlestring = $USER . "@" . hostname() . " " . expand("%:p")
if &term == "screen"
  set t_ts=^[k
  set t_fs=^[\
endif
if &term == "screen" || &term == "xterm" || &term == "xterm-256color"
  set title
endif


""" Yellow Warning status message on opening in Read Only mode
highlight ReadOnlyBanner ctermbg=yellow ctermfg=black guibg=yellow guifg=black

function! StatusLineReadonly()
  if &readonly
    return '%#ReadOnlyBanner# Warning: Read-Only File %#Normal#'
  else
    return '%f %m %r %h %w %y %=%l,%c %p%%'
  endif
endfunction

set statusline=%!StatusLineReadonly()
"""


" Make vim search tags recursively up the path
set tags=./tags;,tags;

" Set max line length for certain types of files using autocmd
" autocmd BufRead,BufNewFile *.js setlocal textwidth=90
" autocmd BufRead,BufNewFile *.coffee set tw=90
autocmd BufRead,BufNewFile *.json setlocal ft=javascript

autocmd BufRead,BufNewFile *.json setlocal tabstop=2
autocmd BufRead,BufNewFile *.json setlocal softtabstop=2
autocmd BufRead,BufNewFile *.json setlocal shiftwidth=2

autocmd BufRead,BufNewFile *.sh colorscheme pablo
autocmd BufRead,BufNewFile *.js,*.coffee colorscheme desert

" For vim-commentary
"autocmd FileType coffee setlocal commentstring=#\ %s
"autocmd FileType js setlocal commentstring=//\ %s
"autocmd FileType vimrc setlocal commentstring=\"\ %s
"autocmd FileType gitconfig setlocal commentstring=#\ %s

"autocmd BufRead,BufNewFile *.yaml tabstop=4
autocmd BufRead,BufNewFile *.py setlocal indentkeys-=: " remove colon from indent keys

" Yaml typically uses 2 spaces for a tab
"autocmd BufRead,BufNewFile *.yml setlocal tabstop=2
"autocmd BufRead,BufNewFile *.yml setlocal softtabstop=2
"autocmd BufRead,BufNewFile *.yml setlocal shiftwidth=2

" Set indent to 2 for all yml
" But only vue and ts files inside abby project
autocmd BufRead,BufNewFile *.yml,~/bin/*.vue,~/bin/*.ts setlocal tabstop=2
autocmd BufRead,BufNewFile *.yml,~/bin/*.vue,~/bin/*.ts setlocal softtabstop=2
autocmd BufRead,BufNewFile *.yml,~/bin/*.vue,~/bin/*.ts setlocal shiftwidth=2

autocmd BufRead,BufNewFile ~/bin/spyglass/*.vue,~/bin/spyglass/*.ts setlocal tabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.vue,~/bin/spyglass/*.ts setlocal softtabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.vue,~/bin/spyglass/*.ts setlocal shiftwidth=2

autocmd BufRead,BufNewFile ~/bin/summit-knowledge-integration/*.vue setlocal tabstop=2
autocmd BufRead,BufNewFile ~/bin/summit-knowledge-integration/*.vue setlocal softtabstop=2
autocmd BufRead,BufNewFile ~/bin/summit-knowledge-integration/*.vue setlocal shiftwidth=2

autocmd BufRead,BufNewFile ~/bin/spyglass/*.gql,~/bin/spyglass/*.graphql setlocal tabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.gql,~/bin/spyglass/*.graphql setlocal softtabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.gql,~/bin/spyglass/*.graphql setlocal shiftwidth=2

autocmd BufRead,BufNewFile ~/bin/spyglass/*.sql setlocal tabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.sql setlocal softtabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.sql setlocal shiftwidth=2

autocmd BufRead,BufNewFile ~/bin/spyglass/*.yml,~/bin/spyglass/*.yaml setlocal tabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.yml,~/bin/spyglass/*.yaml setlocal softtabstop=2
autocmd BufRead,BufNewFile ~/bin/spyglass/*.yml,~/bin/spyglass/*.yaml setlocal shiftwidth=2

filetype plugin indent on
syntax enable

" PLUGINS
execute pathogen#infect()

" call plug#begin('~/.vim/plugged')
" Plugins
" Plug 'rust-lang/rust.vim'
" Plug 'sjl/badwolf'
" call plug#end()

" If you use , as a leader, then you won't be able to repeat in the opposite direction a f, F, t, or T motion
let mapleader = ","

" BINDINGS
" set clipboard=unnamed     " Use system clipboard as default register
" Description: P is a synonym for p, overwrite it.
" Purpose: paste from system clipboard
nnoremap P "+p
if has("unix")
    " For Linux only, create a special keybind for pasting from copy-on-select
    nnoremap <C-P> "*p
endif

    " Note: Shorthand for " (get text from register) when in command mode like searching, for example, is Ctrl-R

" Description:
"     Linux uses two clipboards, * and + (* copy-on-select, + ctrl-c)
"     Windows uses just one clipboard, so * and + are the same
"
"     So on linux, I need to
"      - use * for 'vim' clipboard
"      - use + for 'system' clipboard
"
"     Therefore on Windows, I just
"      - use + for consistency, since either works
"
"     Bonus:
"      - use " for the last used (added to) register
"
" NOTE: Use vnoremap for visual mode commands
"
" Interesting side effect of this command is that when set, the * register is
" cleared.
"
" Purpose: copy to system clipboard
vnoremap Y "+y

" Description:
" c: cut
" but, technically, d does the same thing, by putting it in the register
" (Note -> c also puts into insert mode, which d does not do)
" d: delete (and can paste after)
" So -> overwrite c which I dont use, to delete without being able to paste
" Black hole register is "_
" Use d in combination with black hole register to delete text (/dev/null)
"
" Purpose: Option to delete text without adding to clipboard of any kind
nnoremap C "_d
vnoremap C "_d

" Normal mode: Run python on current file using F5
nmap <F5> :!clear; python3 %<CR>

" Default leader is \
" It's an extra modifer, like shift/ctrl/alt.
" cmd: ,date
map <leader>date :put =strftime('%m/%d/%Y')<CR>
"map <leader>d :put =strftime('%m/%d/%Y') && :echo ='8 hours work'<CR>


""" Copilot Settings
" Toggle GitHub Copilot, off by default.
" The plugin starts its language server when vim opens even if disabled, so
" mark it as already loaded here, and really load it on the first toggle.
let g:copilot_enabled = 0
let g:loaded_copilot = 1

" [start] :Copilot setup
function! ToggleCopilot()
  if g:copilot_enabled
    let g:copilot_enabled = 0
    Copilot disable
    echo "GitHub Copilot disabled"
  else
    if !exists(':Copilot')
      unlet! g:loaded_copilot
      runtime plugin/copilot.vim
      call copilot#Init()
    endif
    let g:copilot_enabled = 1
    Copilot enable
    echo "GitHub Copilot enabled"
  endif
endfunction

" cmd: ,co
nnoremap <leader>co :call ToggleCopilot()<CR>

" Disable default tab completion
let g:copilot_no_tab_map = v:true

" cmd: Ctrl-L
imap <silent><script><expr> <C-L> copilot#Accept("\<CR>")
" cmd: ,ap
nnoremap <leader>ap o# <Esc>A
""" Copilot Settings End


""" coc.nvim Settings

inoremap <silent><expr> <cr> pumvisible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

"This expression seems to be responsible for coc formatting on enter
inoremap <silent><expr> <cr> "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

"This just says autocomplete with the first option if pop up menu is open.
"If it is not open, just do a regular tab.
inoremap <silent><expr> <tab> pumvisible() ? coc#pum#confirm() : "\<C-g>u\<tab>"

" fix Ctrl-N for select next auto completion option in menu
"inoremap <silent><expr> <C-n> coc#pum#visible() ? coc#pum#next(1) : "\<C-n>"

""" coc.nvim Settings End


""" Python LSP (Builtin)

"autocmd FileType python call LspStart()
"if exists(':LspAddServer')
"  call LspAddServer([#{
"      name: 'pylsp',
"      filetype: ['python'],
"      path: 'pylsp'
"  }])
"endif

" completion: Ctrl-Space
"nnoremap <C-Space> <C-x><C-o>

"let g:python3_host_prog = expand('~/bin/docker-python')

inoremap <silent><expr> <C-n> coc#refresh()

""" Python LSP End

""" Buffer System
" Map Alt-Shift-[number] to buffers
for i in range(1, 9)
  exec 'nnoremap <A-S-' . i . '> :b' . i . '<CR>'
endfor

" Command: Alt+Shift+0  (go to the last used buffer)
nnoremap <A-S-0> :b#<CR>

" Command: `:tabnew %%otherfile`  (Open another file in the same directory in new tab)
"   NOTE: `%` represents the current file so have to use `%%`
cnoremap %% <C-R>=expand('%:h').'/'<CR>
""" Buffer System End



" Description:
" Instead of using the black hole register, instead remap p to use the
" 'last used' register, which y (yank) will contribute to, but not d (delete)
"
" Purpose: Tried this but didn't work well for me
"nnoremap p "0p
" The problem to this second approach is that I am used to d putting it into
" the used register... I delete text and paste again to move stuff

" Commands Reference
" ---
" New:
" ---
" diw -> Delete current word (better than wdb, no space at end)
" ciw -> Delete current word + Enter insert mode
" di" -> Delete within quotes ("delete in" quotes)
" di( -> Delete within parenthesis ("delete in" parens)
" :.! ls -> Insert output from command directly into vim
" gv -> Select last used visual selection
" s -> substitute: delete current character (and go to insert mode)
"
" Supertab:
" --------
" Ctrl-p -> Go up one item in list (instead of arrow keys)
" Ctrl-n -> Go down one item in list (instead of array keys)
"
" Tags:
" ----
" Shift-v + k -> See definition/implementation code of function call
" ---
" D: delete from cursor to end of line (not including EOL)
" u: Undo
" Ctrl-r: Redo
" a: go into insert mode, one character to the right
" A: go into insert mode, at end of the line
" :set paste  -> turn paste on (better indentation formatting)
" :set paste! -> turn paste off
" :%s/word_to_remove/word_to_add/g -> Search and replace (Global)
" :s/word_to_remove/word_to_add/g -> Search and replace (Current Line)
" % -> While on bracket, brings to matching bracket
" Copy from vim to vim: select text, y (yank), shift-insert
" Copy from vim to clipboard: select text, shift-y, Ctrl-v
" Paste from clipboard to vim: select text, shift-p
" dd -> Delete current line (surprised how helpful this is)
" Ctrl-O: Backwards to last spot looking at (best description...)
" Ctrl-I: Fowards: opposite of to last spot
" . -> The dot means repeat the last set of commands
" vu -> Visual Select Character, make lowercase
" vU -> Visual Select Character, make uppercase
"
" Macros
"   q <name>:           start macro and give it a name (ex. q2)
"   q:                  same key again to stop recording macro
"   <keys to replay>:   keys you want to to replay in the macro
"   @<name>:            Play the macro, by name
"   @@:                 Replay last macro used
"   4@@:                Replay last macro used 4 times
"
" Multi line comments in Python or Coffeescript
"   Ctrl-V:     Enter Visual Block where you'd like comments to start
"   j:          Go down until you reach where comments should end
"   Shift-i:    Begin insert mode for the comment characters
"   [Shift-a]:  Use this instead to add new characters to the right of current
"   #:          Use # (or //, etc) to add comment to every line denoted by visual block
"   Escape:     When finished. Type `Escape Escape` to power through delay bug
"
" Marks
"   ma:  Create mark a
"   mb:  Create mark b
"   `a:  Go to mark a
"   `b:  Go to mark b
"
" Vim Commentary
"   gcc: Comment out current line (toggles)
"   gcj: Comment out current line and line below (toggles)
"   gc3j: Comment out 3 lines (toggles)
"   gcG: Comment out from cursor to end of file (toggles)
"   gcap: Comment out paragraph (toggles)
"   gcgc: Uncomments adjacent commented lines (*)
"
" When opening a file that is read only because of permissions, can still save
"   :w !sudo tee %
"
" Modify file according to your expandtab setting, very useful for
" formatting a file from tabs to spaces.
"   :retab
"
" Overview of Copy & Paste Mappings
"   y:              Copy to VIM/RAM clipboard
"   P:              Paste from System clipboard
"   Ctrl-P:         Paste from VIM/RAM clipboard
"
"   Y:          Copy to system clipboard (from VIM)
"   Shift+Ins:  Paste from system clipboard
"
" Set a temporary vertical line to help not exceed maximum characters
"   :set colorcolumn=78
"
" Use regex with search '/', or global ':g'.
"   /[A-Z][A-Z][A-Z]    # Ex. 3 capital letters in sequence
"   :g[A-Z][A-Z][A-Z]
"
" Run command with vim
"   :!{command}         # Opens new window with command results (q to exit)
"   !!                  # Run without command mode, and insert value of results into vim
"
" Show full path of current file
"   1Ctrl-G             # Use higher number if referring to another buffer
"
" Insert Unicode Characters
"   i
"   Ctrl-V
"   u2713
"
" Paste from buffer into search line. Ctrl-R then buffer.
"   Ctrl-R 0    (linux: vim register/clipboard)
"   Ctrl-R *    (linux: system register/clipboard)
"   Ctrl-R +    (windows: system and vim register/clipboard)
"   Ctrl-R "    (last used register/clipboard)
"
" Edit file without Vim adding automatic new line at end of file.
"   :set binary
"   :set noeol
"   :w
"
" Search and Replace on ONLY highlighted text (visual or visual block)
"   Shift-V         (highlight, then j or k to go up or down)
"   :               (type colon aka. Shift-; to open command as :'<,'>
"   s/null/None    (type /s then replace null with None)
"
" Use string to search copied from outside of vim
"   :/
"   Ctrl-R *    (paste from system clipboard)
"
" Vim Buffers
"   :tabnew ~/.vimrc
"   :ls + /
"   :b <name>
"   :b <number>
"   :bnext
"   :bprev
"
" Highlight and replace!
"   :'<,'>   # starts with this
"   :'<,'>s/replace_this/with_this
"   :'<,'>!sort  →  sort just the highlighted lines
"   :'<,'>normal @a  →  replay macro a on each line in the selection
"   :'<,'>write part.txt  →  write selection into a new file
"
" Sort list alphabetically
"   Highlight lines to sort, then
"   :'<,'>   # starts with this
"   :'<,'>%sort
"
" Open commands in buffer mode (new tab)
"   :find filename → search for filename in your path setting
"   :tabnew filename → open file in a new empty split
"   :tabedit filename → open file in a new tab
"   :split filename or :sp filename → horizontal split and open file
"   :e filename → edit file in current window (buffer)

" Notes
" ---
" Check if Vim supports copy/paste from clipboard in the following ways:
" :echo has('clipboard') -> 1 for enabled clipboard
" `vim --version | grep .xterm_clipboard -o` ->
"   +xterm_clipboard MEANS CLIPBOARD IS ENABLED
"   -xterm_clipboard MEANS CLIPBOARD IS DISABLED
" To install vim that has a build with clipboard enabled:
" run `sudo apt-get purge vim`
" run `sudo apt-get autoremove vim`
" (old Ubuntu) run `apt-get install vim-gnome`
" (new Ubuntu) run `apt-get install vim-gtk3` (Working)
" Recheck `vim --version | grep clipboard`

" Use `dos2unix .vimrc` to get linux only line endings

" run `sudo apt-get install universal-ctags`
" run `ctags -R .`
"
" Plugins
" ---
" .vim/autoload/pathogen.vim
" .vim/bundle/vim-coffee-script
" .vim/bundle/vim-commentary
" .vim/bundle/vim-stylus
" .vim/bundle/copilot.vim
