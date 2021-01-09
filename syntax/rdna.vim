" Language: RDNA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn match rdnaComment "//.*$"
syn match rdnaComment ";.*$"
syn match rdnaComment ".*=.*"

syn match rdnaNumber "\<0[xX]\x\+\>"
syn match rdnaNumber "\<\d\+\>"
syn match rdnaNumber "\<0[oO]\o\+\>"

syn match rdnaFloat "\<\d\+\."
syn match rdnaFloat "\<\d\+\.\d\+\>"
syn match rdnaFloat "\.\d\+\>"

hi def link rdnaComment Comment
hi def link rdnaNumber  Number
hi def link rdnaFloat   Float
hi def link rdnaLabel   Underlined

let b:current_syntax = "rdna"
