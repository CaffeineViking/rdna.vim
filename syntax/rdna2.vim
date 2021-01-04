" Language: RDNA 2
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax") && b:current_syntax == "rdna2"
    finish
endif

if !exists("b:current_syntax")
    let b:current_syntax = "rdna2"
endif
