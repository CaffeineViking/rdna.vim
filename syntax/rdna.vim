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

syn match rdnaLabel "^\w\{-}:"

syn match rdnaScalarRegister "\<s\d\+\>"
syn match rdnaScalarRegister "\[s\d\+\(\s*,\s*s\d\+\)*\]"
syn match rdnaScalarRegister "\<s\[\d\+:\d\+\]"

syn match rdnaVectorRegister "\<v\[\d\+:\d\+\]"
syn match rdnaVectorRegister "\<v\d\+\>"
syn match rdnaVectorRegister "\[v\d\+\(\s*,\s*v\d\+\)*\]"

syn match rdnaScalarInstruction "\<s_\w\{-}\>"
syn match rdnaVectorInstruction "\<v_\w\{-}\>"
syn match rdnaBranchInstruction "\<s_cbranch_\w\{-}\>"
syn match rdnaMemoryInstruction "\<\(buffer\|sample\|gather\|image\|flat\|ds\)_\w\{-}\>"

syn keyword rdnaControlInstruction s_endpgm s_endpgm_saved s_nop s_trap s_rfe s_setprio
syn keyword rdnaControlInstruction s_version s_code_end s_sendmsg s_clause s_sleep
syn keyword rdnaBranchInstruction s_branch s_setpc s_swappc s_getpc s_getpc_b64
syn keyword rdnaBranchInstruction s_call_b64 s_subvector_loop_begin s_subvector_loop_end
syn keyword rdnaMemoryInstruction get_resinfo

hi def link rdnaComment Comment
hi def link rdnaInteger Number
hi def link rdnaFloat   Float

let b:current_syntax = "rdna"
