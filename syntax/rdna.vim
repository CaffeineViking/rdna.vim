" Language: AMD RDNA ISA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn case ignore

syn match rdnaComment "^;.*"
syn match rdnaComment "//.*"
syn match rdnaComment "^.*=.*$"

syn match rdnaNumber "\<[-+]\?[0-9]\+\(\.[0-9]\+\)\?\>"
syn match rdnaNumber "\<0[xX][0-9a-fA-F]\+\>"

syn match rdnaLabel "^\s*[a-zA-Z][a-zA-Z0-9_]*:$"he=e-1

syn match rdnaConstant "\<lit(0[xX][0-9a-fA-F]\+)\>"
syn match rdnaConstant "\<dmask:0[xX][0-9a-fA-F]\+\>"
syn match rdnaConstant "\<dim:[A-Z][A-Z0-9_]*\>"
syn keyword rdnaConstant null offen

syn case match

hi def link rdnaComment  Comment
hi def link rdnaNumber   Number
hi def link rdnaLabel    Label
hi def link rdnaConstant Constant

let b:current_syntax = "rdna"
