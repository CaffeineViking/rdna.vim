" Language: RDNA 2
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax")
    finish
endif

syn match rdna2Comment "//.*$"
syn match rdna2Comment ";.*$"
syn match rdna2Comment ".*=.*"

syn match rdna2Number "\<0[xX]\x\+\>"
syn match rdna2Number "\<\d\+\>"
syn match rdna2Number "\<\d+\.\d+\>"

syn match rdna2Label "^\w\+:$"

syn match rdna2ScalarRegister "\<s\d\+\>"
syn match rdna2ScalarRegister "\[s\d\+\(\s*,\s*s\d\+\)*\]"
syn match rdna2ScalarRegister "\<s\[\d\+:\d\+\]"

syn match rdna2VectorRegister "\<v\d\+\>"
syn match rdna2VectorRegister "\[v\d\+\(\s*,\s*v\d\+\)*\]"
syn match rdna2VectorRegister "\<v\[\d\+:\d\+\]"

hi def link rdna2Comment        Comment
hi def link rdna2Number         Number
hi def link rdna2Label          Underlined
hi def link rdna2ScalarRegister rdna2Scalar
hi def link rdna2VectorRegister rdna2Vector
hi def link rdna2Scalar         Identifier
hi def link rdna2Vector         Type

let b:current_syntax = "rdna2"
