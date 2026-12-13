" coboblue.nvim | MIT
" Neovim may find this file before the Lua theme at the same location.
if has('nvim-0.8') && filereadable(expand('<sfile>:p:r') . '.lua')
  execute 'luafile ' . fnameescape(expand('<sfile>:p:r') . '.lua')
  finish
endif

set background=dark
highlight clear
if exists('g:syntax_on')
  syntax reset
endif
let g:colors_name = 'coboblue'

" RGB, xterm-256 and ANSI colors.
let s:palette = {
      \ 'bg':         ['#222729', 235,  0],
      \ 'fg':         ['#d3d7cf', 188,  7],
      \ 'cursorline': ['#2a3032', 236,  8],
      \ 'selection':  ['#3a4246', 238,  8],
      \ 'white':      ['#eeeeec', 255, 15],
      \ 'gray':       ['#8f8f8f', 245,  7],
      \ 'darkgray':   ['#6c6c6c', 242,  8],
      \ 'cursor_bg':  ['#f2f1f0', 255, 15],
      \ 'blue':       ['#729fcf', 110, 12],
      \ 'darkblue':   ['#3465a4',  25,  4],
      \ 'cyan':       ['#34e2e2',  80, 14],
      \ 'darkcyan':   ['#06989a',  30,  6],
      \ 'magenta':    ['#ad7fa8', 139, 13],
      \ 'red':        ['#ef3939', 203,  9],
      \ 'green':      ['#8ae234', 113, 10],
      \ 'darkgreen':  ['#4e9a06',  64,  2],
      \ 'yellow':     ['#fce94f', 227, 11],
      \ 'brown':      ['#af5f00', 130,  3],
      \ 'ice':        ['#5fd7ff',  81, 14],
      \ 'diag_error': ['#ff6b6b', 203,  9],
      \ }

function! s:paint(groups, fg, bg, style, sp) abort
  let style = empty(a:style) ? 'NONE' : a:style
  let termstyle = style ==# 'undercurl' ? 'underline' : style
  let fields = ['gui=' . style, 'cterm=' . termstyle, 'term=' . termstyle]
  for [key, name] in [['fg', a:fg], ['bg', a:bg], ['sp', a:sp]]
    let [rgb, idx, ansi] = empty(name) ? ['NONE', 'NONE', 'NONE'] : s:palette[name]
    call add(fields, 'gui' . key . '=' . rgb)
    if key !=# 'sp'
      let color = &t_Co >= 256 ? idx : ansi
      if &t_Co <= 8 && type(color) == type(0)
        let color = color % 8
      endif
      call add(fields, 'cterm' . key . '=' . color)
    endif
  endfor
  for name in split(a:groups)
    execute 'highlight' name join(fields)
  endfor
endfunction

" Editor
call s:paint('Normal NormalFloat', 'fg', 'bg', '', '')
call s:paint('FloatBorder Conceal', 'gray', 'bg', '', '')
call s:paint('ColorColumn CursorColumn CursorLine', '', 'cursorline', '', '')
call s:paint('Cursor', 'bg', 'cursor_bg', '', '')
call s:paint('lCursor CursorIM', 'bg', 'white', '', '')
call s:paint('CursorLineNr', 'yellow', 'cursorline', 'bold', '')

" Gutter and folds
call s:paint('LineNr', 'darkcyan', 'bg', '', '')
call s:paint('SignColumn', 'fg', 'bg', '', '')
call s:paint('FoldColumn Folded', 'darkgray', 'bg', 'bold', '')

" Windows and tabs
call s:paint('StatusLine', 'blue', 'gray', 'bold', '')
call s:paint('StatusLineNC', 'bg', 'gray', '', '')
call s:paint('WinSeparator VertSplit', 'gray', 'bg', '', '')
call s:paint('TabLine', 'bg', 'fg', '', '')
call s:paint('TabLineFill', '', 'bg', '', '')
call s:paint('TabLineSel', 'white', 'darkblue', 'bold', '')

" Completion
call s:paint('Pmenu', 'fg', 'darkgray', '', '')
call s:paint('PmenuSel', 'white', 'darkblue', 'bold', '')
call s:paint('PmenuSbar', '', 'gray', '', '')
call s:paint('PmenuThumb', '', 'white', '', '')

" Selection and search
call s:paint('Visual', '', 'selection', '', '')
call s:paint('VisualNOS', '', 'selection', 'underline', '')
call s:paint('Search', 'white', 'darkblue', 'underline', '')
call s:paint('IncSearch', 'darkblue', 'gray', 'bold', '')
call s:paint('CurSearch', 'darkblue', 'yellow', 'bold', '')

" Navigation
call s:paint('MatchParen', 'white', 'darkblue', 'bold', '')
call s:paint('NonText', 'darkblue', 'bg', '', '')
call s:paint('SpecialKey', 'darkcyan', '', '', '')
call s:paint('Whitespace', 'darkgray', '', '', '')

" Messages and menus
call s:paint('Directory', 'cyan', '', '', '')
call s:paint('Title', 'magenta', '', 'bold', '')
call s:paint('ErrorMsg', 'white', 'darkblue', '', '')
call s:paint('WarningMsg', 'red', '', 'bold', '')
call s:paint('MoreMsg', 'darkgreen', '', '', '')
call s:paint('ModeMsg', 'ice', '', 'bold', '')
call s:paint('Question', 'green', '', '', '')
call s:paint('WildMenu', 'yellow', 'bg', '', '')
call s:paint('Todo', 'red', 'darkblue', 'bold', '')

" Syntax
call s:paint('Comment SpecialComment', 'darkgreen', 'bg', 'italic', '')
call s:paint('Constant Tag', 'blue', 'bg', '', '')
call s:paint('String Character Debug', 'red', 'bg', '', '')
call s:paint('Number Boolean Float', 'magenta', 'bg', '', '')
call s:paint('Identifier', 'darkcyan', 'bg', '', '')
call s:paint('Function', 'cyan', 'bg', '', '')
call s:paint('Statement Conditional Repeat Label Keyword Exception', 'darkblue', 'bg', '', '')
call s:paint('Include Type StorageClass Structure Typedef', 'darkblue', 'bg', '', '')
call s:paint('Operator Delimiter', 'fg', 'bg', '', '')
call s:paint('PreProc Define Macro PreCondit Special SpecialChar', 'brown', 'bg', '', '')
call s:paint('Underlined', '', '', 'underline', '')
call s:paint('Bold', '', '', 'bold', '')
call s:paint('Italic', '', '', 'italic', '')
call s:paint('Ignore', 'bg', '', '', '')

" Errors and changes
call s:paint('Error', 'white', 'red', '', '')
call s:paint('Added', 'darkgreen', '', '', '')
call s:paint('Changed', 'magenta', '', '', '')
call s:paint('Removed', 'red', '', '', '')
call s:paint('DiffAdd', '', 'darkblue', '', '')
call s:paint('DiffChange', '', 'magenta', '', '')
call s:paint('DiffDelete', 'blue', 'cyan', '', '')
call s:paint('DiffText', '', 'red', 'bold', '')

" Diagnostics
call s:paint('DiagnosticError', 'diag_error', '', '', '')
call s:paint('DiagnosticWarn', 'yellow', '', '', '')
call s:paint('DiagnosticInfo', 'blue', '', '', '')
call s:paint('DiagnosticHint', 'cyan', '', '', '')
call s:paint('DiagnosticOk', 'green', '', '', '')
call s:paint('DiagnosticUnderlineError', '', '', 'undercurl', 'diag_error')
call s:paint('DiagnosticUnderlineWarn', '', '', 'undercurl', 'yellow')
call s:paint('DiagnosticUnderlineInfo', '', '', 'undercurl', 'blue')
call s:paint('DiagnosticUnderlineHint', '', '', 'undercurl', 'cyan')
call s:paint('DiagnosticVirtualTextError DiagnosticSignError', 'diag_error', 'bg', '', '')
call s:paint('DiagnosticVirtualTextWarn DiagnosticSignWarn', 'yellow', 'bg', '', '')
call s:paint('DiagnosticVirtualTextInfo DiagnosticSignInfo', 'blue', 'bg', '', '')
call s:paint('DiagnosticVirtualTextHint DiagnosticSignHint', 'cyan', 'bg', '', '')

" Spelling
call s:paint('SpellBad', '', '', 'undercurl', 'red')
call s:paint('SpellCap', '', '', 'undercurl', 'blue')
call s:paint('SpellLocal', '', '', 'undercurl', 'cyan')
call s:paint('SpellRare', '', '', 'undercurl', 'magenta')

" GitSigns and Telescope
call s:paint('GitSignsAdd', 'darkgreen', 'bg', '', '')
call s:paint('GitSignsChange', 'magenta', 'bg', '', '')
call s:paint('GitSignsDelete', 'red', 'bg', '', '')
call s:paint('TelescopeNormal', 'fg', 'bg', '', '')
call s:paint('TelescopeBorder', 'gray', 'bg', '', '')
call s:paint('TelescopeTitle', 'magenta', 'bg', 'bold', '')
call s:paint('TelescopePromptNormal', 'fg', 'cursorline', '', '')
call s:paint('TelescopePromptBorder', 'gray', 'cursorline', '', '')
call s:paint('TelescopeResultsTitle', 'blue', 'bg', 'bold', '')
call s:paint('TelescopePreviewTitle', 'cyan', 'bg', 'bold', '')
call s:paint('TelescopeSelection', '', 'cursorline', 'bold', '')
call s:paint('TelescopeMatching', 'yellow', '', 'bold', '')

" LSP references
call s:paint('LspReferenceText LspReferenceRead LspReferenceWrite', '', 'cursorline', '', '')

" Preserve selection contrast on terminals where bright black maps to black.
if &t_Co <= 8
  highlight Visual ctermbg=NONE cterm=reverse term=reverse
  highlight VisualNOS ctermbg=NONE cterm=reverse,underline term=reverse,underline
  highlight Folded ctermfg=7
  highlight FoldColumn ctermfg=7
  highlight Whitespace ctermfg=7
endif
highlight! link cIncluded Include
if exists(':YcmCompleter')
  call s:paint('YcmErrorSection', 'white', 'red', 'bold', '')
endif

unlet s:palette
delfunction s:paint
