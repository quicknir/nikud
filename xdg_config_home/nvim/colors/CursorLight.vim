" Name: CursorLight
" Description: Cursor-Light truecolor scheme for Neovim

hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "CursorLight"
set background=light

" Palette:
" Background:          #FCFCFC
" Background Light:    #F3F3F3
" Foreground:          #141414
" Keywords (Red):      #B31B3F
" Functions (Orange):  #DB704B
" Strings (Purple):    #9E94D5
" Types/Consts (Blue): #206595
" Comments (Gray):     #6F6F6F
" Numbers (Magenta):   #B8448B
" Properties (P-Blue): #6049B3
" Built-ins (Teal):    #6F9BA6
" Macros (Green):      #1F8A65

" Editor UI
hi Normal         guifg=#141414 guibg=#FCFCFC gui=NONE
hi NormalFloat    guifg=#141414 guibg=#F3F3F3 gui=NONE
hi FloatBorder    guifg=#6F6F6F guibg=#F3F3F3 gui=NONE
hi Cursor         guifg=#FCFCFC guibg=#141414 gui=NONE
hi CursorLine     guibg=#F3F3F3 gui=NONE
hi CursorColumn   guibg=#F3F3F3 gui=NONE
hi ColorColumn    guibg=#F3F3F3 gui=NONE
hi LineNr         guifg=#6F6F6F guibg=#FCFCFC gui=NONE
hi CursorLineNr   guifg=#141414 guibg=#F3F3F3 gui=bold
hi SignColumn     guifg=#6F6F6F guibg=#FCFCFC gui=NONE
hi FoldColumn     guifg=#6F6F6F guibg=#FCFCFC gui=NONE
hi Folded         guifg=#6F6F6F guibg=#F3F3F3 gui=NONE
hi VertSplit      guifg=#F3F3F3 guibg=#FCFCFC gui=NONE
hi WinSeparator   guifg=#F3F3F3 guibg=#FCFCFC gui=NONE
hi StatusLine     guifg=#141414 guibg=#F3F3F3 gui=bold
hi StatusLineNC   guifg=#6F6F6F guibg=#F3F3F3 gui=NONE
hi TabLine        guifg=#6F6F6F guibg=#F3F3F3 gui=NONE
hi TabLineFill    guifg=#6F6F6F guibg=#F3F3F3 gui=NONE
hi TabLineSel     guifg=#206595 guibg=#FCFCFC gui=bold
hi Pmenu          guifg=#141414 guibg=#F3F3F3 gui=NONE
hi PmenuSel       guifg=#FCFCFC guibg=#206595 gui=NONE
hi PmenuSbar      guibg=#F3F3F3 gui=NONE
hi PmenuThumb     guibg=#6F6F6F gui=NONE
hi Visual         guibg=#F3F3F3 gui=NONE
hi Search         guifg=#141414 guibg=#F3F3F3 gui=underline,bold
hi IncSearch      guifg=#FCFCFC guibg=#DB704B gui=bold
hi CurSearch      guifg=#FCFCFC guibg=#DB704B gui=bold
hi MatchParen     guifg=#B31B3F guibg=#F3F3F3 gui=bold
hi NonText        guifg=#6F6F6F gui=NONE
hi SpecialKey     guifg=#6F6F6F gui=NONE
hi Whitespace     guifg=#F3F3F3 gui=NONE
hi EndOfBuffer    guifg=#F3F3F3 gui=NONE
hi Directory      guifg=#206595 gui=bold
hi Title          guifg=#206595 gui=bold
hi ErrorMsg       guifg=#B31B3F guibg=#FCFCFC gui=bold
hi WarningMsg     guifg=#DB704B guibg=#FCFCFC gui=bold
hi ModeMsg        guifg=#141414 gui=bold
hi MoreMsg        guifg=#1F8A65 gui=bold
hi Question       guifg=#206595 gui=bold
hi WildMenu       guifg=#FCFCFC guibg=#206595 gui=bold

" Diff
hi DiffAdd        guifg=#1F8A65 guibg=#F3F3F3 gui=NONE
hi DiffChange     guifg=#206595 guibg=#F3F3F3 gui=NONE
hi DiffDelete     guifg=#B31B3F guibg=#F3F3F3 gui=NONE
hi DiffText       guifg=#DB704B guibg=#F3F3F3 gui=bold
hi Added          guifg=#1F8A65 gui=NONE
hi Changed        guifg=#206595 gui=NONE
hi Removed        guifg=#B31B3F gui=NONE

" Diagnostics
hi DiagnosticError            guifg=#B31B3F gui=NONE
hi DiagnosticWarn             guifg=#DB704B gui=NONE
hi DiagnosticInfo             guifg=#206595 gui=NONE
hi DiagnosticHint             guifg=#6F9BA6 gui=NONE
hi DiagnosticUnderlineError   guisp=#B31B3F gui=underline
hi DiagnosticUnderlineWarn    guisp=#DB704B gui=underline
hi DiagnosticUnderlineInfo    guisp=#206595 gui=underline
hi DiagnosticUnderlineHint    guisp=#6F9BA6 gui=underline

" Standard Syntax Groups
hi Comment        guifg=#6F6F6F gui=italic

hi Constant       guifg=#206595 gui=NONE
hi String         guifg=#9E94D5 gui=NONE
hi Character      guifg=#9E94D5 gui=NONE
hi Number         guifg=#B8448B gui=NONE
hi Boolean        guifg=#206595 gui=NONE
hi Float          guifg=#B8448B gui=NONE

hi Identifier     guifg=#6049B3 gui=NONE
hi Function       guifg=#DB704B gui=NONE

hi Statement      guifg=#B31B3F gui=NONE
hi Conditional    guifg=#B31B3F gui=NONE
hi Repeat         guifg=#B31B3F gui=NONE
hi Label          guifg=#B31B3F gui=NONE
hi Operator       guifg=#B31B3F gui=NONE
hi Keyword        guifg=#B31B3F gui=NONE
hi Exception      guifg=#B31B3F gui=NONE

hi PreProc        guifg=#1F8A65 gui=NONE
hi Include        guifg=#1F8A65 gui=NONE
hi Define         guifg=#1F8A65 gui=NONE
hi Macro          guifg=#1F8A65 gui=NONE
hi PreCondit      guifg=#1F8A65 gui=NONE

hi Type           guifg=#206595 gui=NONE
hi StorageClass   guifg=#B31B3F gui=NONE
hi Structure      guifg=#206595 gui=NONE
hi Typedef        guifg=#206595 gui=NONE

hi Special        guifg=#6F9BA6 gui=NONE
hi SpecialChar    guifg=#6F9BA6 gui=NONE
hi Tag            guifg=#206595 gui=NONE
hi Delimiter      guifg=#141414 gui=NONE
hi SpecialComment guifg=#6F6F6F gui=italic,bold
hi Debug          guifg=#DB704B gui=NONE

hi Underlined     guifg=#206595 gui=underline
hi Error          guifg=#B31B3F guibg=#F3F3F3 gui=bold
hi Todo           guifg=#1F8A65 guibg=#F3F3F3 gui=bold

" Tree-sitter / Neovim semantic links
hi! link @variable                    Normal
hi! link @variable.builtin            Special
hi! link @variable.parameter          Identifier
hi! link @variable.member             Identifier
hi! link @property                    Identifier
hi! link @field                       Identifier
hi! link @constant                    Constant
hi! link @constant.builtin            Special
hi! link @constant.macro              Macro
hi! link @module                      Type
hi! link @string                      String
hi! link @string.escape               Special
hi! link @string.special              Special
hi! link @character                   Character
hi! link @number                      Number
hi! link @boolean                     Boolean
hi! link @float                       Float
hi! link @function                    Function
hi! link @function.builtin            Special
hi! link @function.call               Function
hi! link @function.macro              Macro
hi! link @function.method             Function
hi! link @function.method.call        Function
hi! link @constructor                 Type
hi! link @operator                    Operator
hi! link @keyword                     Keyword
hi! link @keyword.function            Keyword
hi! link @keyword.operator            Keyword
hi! link @keyword.import              Include
hi! link @keyword.return              Keyword
hi! link @keyword.conditional         Conditional
hi! link @keyword.repeat              Repeat
hi! link @keyword.exception           Exception
hi! link @type                        Type
hi! link @type.builtin                Special
hi! link @type.definition             Typedef
hi! link @attribute                   Macro
hi! link @comment                     Comment
hi! link @punctuation                 Delimiter
