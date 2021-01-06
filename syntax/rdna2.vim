" Language: RDNA 2
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn match rdna2Comment "//.*$"
syn match rdna2Comment "^;.*$"
syn match rdna2Comment ".*=.*"

hi def link rdna2Comment Comment

let b:current_syntax = "rdna2"
