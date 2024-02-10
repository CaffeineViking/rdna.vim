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

syn match rdnaLabel "^\s*[a-z_][a-z0-9_]*:$"he=e-1

syn match rdnaConstant "\<lit(.*)\>"
syn match rdnaConstant "\<dim:.*\>"

syn case match

hi def link rdnaComment  Comment
hi def link rdnaNumber   Number
hi def link rdnaLabel    Label
hi def link rdnaConstant Constant

let b:current_syntax = "rdna"
