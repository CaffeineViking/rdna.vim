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

syn match rdnaScalar "\<s\[\d\+:\d\+\]"
syn match rdnaScalar "\<s\d\+\>"
syn match rdnaScalar "\[s\d\+\(\s*,\s*s\d\+\)*\]"

syn match rdnaScalar "\<s_\w\{-}\>"

syn match rdnaVector "\<v\[\d\+:\d\+\]"
syn match rdnaVector "\<v\d\+\>"
syn match rdnaVector "\[v\d\+\(\s*,\s*v\d\+\)*\]"

syn match rdnaVector "\<v_\w\{-}\>"

hi def link rdnaComment Comment
hi def link rdnaNumber  Number
hi def link rdnaFloat   Float

let b:current_syntax = "rdna"
