" Language: RDNA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn match rdnaComment "//.*$"
syn match rdnaComment ";.*$"
syn match rdnaComment ".*=.*"

syn match rdnaInteger "\<0[xX]\x\+\>"
syn match rdnaInteger "\<\d\+\>"
syn match rdnaInteger "\<0[oO]\o\+\>"

syn match rdnaFloat "\<\d\+\."
syn match rdnaFloat "\<\d\+\.\d\+\>"
syn match rdnaFloat "\.\d\+\>"

syn match rdnaSGPR "\<s\d\+\>"
syn match rdnaSGPR "\[s\d\+\(\s*,\s*s\d\+\)*\]"
syn match rdnaSGPR "\<s\[\d\+:\d\+\]"

syn match rdnaSALU "\<s_\w\{-}\>"

syn match rdnaVGPR "\<v\[\d\+:\d\+\]"
syn match rdnaVGPR "\<v\d\+\>"
syn match rdnaVGPR "\[v\d\+\(\s*,\s*v\d\+\)*\]"

syn match rdnaVALU "\<v_\w\{-}\>"

hi def link rdnaComment Comment
hi def link rdnaInteger Number
hi def link rdnaFloat   Float

let b:current_syntax = "rdna"
