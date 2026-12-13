" coboblue.nvim | MIT
" Each swatch pairs a true-color value with its terminal fallback.
set background=dark
highlight clear
if exists('g:syntax_on')
  syntax reset
endif
let g:colors_name = 'coboblue'

let s:swatches = {
      \ 'base':  ['#2e3436', 'Black'],
      \ 'ink':   ['#d3d7cf', 'LightGray'],
      \ 'dim':   ['#6c6c6c', 'DarkGray'],
      \ 'edge':  ['#a8a8a8', 'Gray'],
      \ 'snow':  ['#eeeeec', 'White'],
      \ 'paper': ['#f2f1f0', 'DarkCyan'],
      \ 'blue':  ['#3465a4', 'DarkBlue'],
      \ 'sky':   ['#729fcf', 'Blue'],
      \ 'ice':   ['#5fd7ff', 'LightBlue'],
      \ 'teal':  ['#06989a', 'DarkCyan'],
      \ 'aqua':  ['#34e2e2', 'Cyan'],
      \ 'moss':  ['#4e9a06', 'DarkGreen'],
      \ 'leaf':  ['#8ae234', 'Green'],
      \ 'berry': ['#ad7fa8', 'Magenta'],
      \ 'red':   ['#ef3939', 'Red'],
      \ 'gold':  ['#fce94f', 'Yellow'],
      \ 'rust':  ['#af5f00', 'Brown'],
      \ 'honey': ['#af5f00', 'DarkYellow'],
      \ 'fg':    ['fg', 'fg'],
      \ 'bg':    ['bg', 'bg'],
      \ }

function! s:paint(groups, front, back, ...) abort
  let fields = []
  for [slot, swatch] in [['fg', a:front], ['bg', a:back]]
    if !empty(swatch)
      let [rgb, color] = s:swatches[swatch]
      call add(fields, 'gui' . slot . '=' . rgb)
      call add(fields, 'cterm' . slot . '=' . color)
    endif
  endfor
  for group in split(a:groups)
    execute 'highlight' group join(fields + a:000)
  endfor
endfunction

call s:paint('Normal', 'ink', 'base')

" Syntax
call s:paint('Comment', 'moss', 'base', 'cterm=NONE')
call s:paint('Constant', 'sky', 'base', 'cterm=NONE')
call s:paint('String', 'red', 'base', 'cterm=NONE')
call s:paint('Statement Type', 'blue', 'base', 'cterm=NONE gui=NONE')
call s:paint('Identifier LineNr', 'teal', 'base', 'cterm=NONE')
call s:paint('PreProc', 'honey', 'base', 'cterm=NONE')
call s:paint('Special', 'rust', 'base', 'cterm=NONE')
call s:paint('Include NonText', 'blue', 'base')
call s:paint('cIncluded', 'fg', 'base')
call s:paint('Ignore', 'bg', '')
call s:paint('Todo', 'red', 'blue')
highlight Underlined gui=underline term=underline cterm=underline

" Navigation and selection
call s:paint('Cursor', 'base', 'paper')
call s:paint('lCursor', 'base', 'snow')
call s:paint('Search', 'snow', 'blue', 'term=underline cterm=underline')
call s:paint('IncSearch', 'blue', 'edge')
call s:paint('Visual', 'sky', 'snow', 'cterm=reverse')
call s:paint('VisualNOS', 'sky', 'snow', 'cterm=reverse,underline')
highlight MatchParen ctermfg=fg
call s:paint('FoldColumn Folded', 'dim', 'base', 'term=bold cterm=bold')
call s:paint('Directory', 'aqua', '')
call s:paint('SpecialKey', 'teal', '')

" Window frame and messages
call s:paint('StatusLineNC VertSplit', 'base', 'edge', 'gui=NONE cterm=NONE term=NONE')
call s:paint('StatusLine', 'sky', 'edge', 'gui=bold cterm=NONE term=NONE')
call s:paint('TabLine', 'base', 'ink')
call s:paint('TabLineFill', '', 'base', 'cterm=NONE term=NONE')
call s:paint('Title', 'berry', '', 'gui=bold cterm=bold')
call s:paint('ErrorMsg', 'snow', 'blue')
call s:paint('WarningMsg', 'red', '', 'gui=bold')
call s:paint('ModeMsg', 'ice', '', 'gui=NONE')
call s:paint('MoreMsg', 'moss', '', 'gui=NONE')
call s:paint('Question', 'leaf', '', 'cterm=NONE')

" Diffs and completion
call s:paint('DiffDelete', 'sky', 'aqua')
call s:paint('DiffAdd', '', 'blue', 'term=NONE cterm=NONE')
call s:paint('DiffChange', '', 'berry', 'cterm=NONE')
highlight DiffText ctermbg=Red cterm=bold
call s:paint('WildMenu', 'gold', 'base', 'term=NONE cterm=NONE')
call s:paint('PmenuSel', 'snow', 'blue', 'term=bold cterm=bold')
let s:compact = &t_Co <= 8
call s:paint('Pmenu', s:compact ? 'base' : 'ink', s:compact ? 'edge' : 'dim', 'term=NONE cterm=NONE')
if exists(':YcmCompleter')
  call s:paint('YcmErrorSection', 'snow', 'red', 'cterm=bold')
endif

unlet s:swatches s:compact
delfunction s:paint
