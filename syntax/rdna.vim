" Language: AMD RDNA ISA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn case ignore

syn match rdnaComment ";.*"
syn match rdnaComment "//.*"

syn case match

hi def link rdnaComment Comment

let b:current_syntax = "rdna"
