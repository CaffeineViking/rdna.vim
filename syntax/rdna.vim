" Language: RDNA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

if exists("b:current_syntax") && b:current_syntax == "rdna"
    finish
endif

syn keyword rdnaType VS HS DS GS AS MS PS CS

syn keyword rdnaHeader shader asic type
syn keyword rdnaHeader sgpr_count vgpr_count
syn keyword rdnaHeader wave_size

syn match rdnaASIC "\<GFX\w*\>"

syn match rdnaComment "//.*$"
syn match rdnaComment ";.*$"
syn match rdnaComment ".*=.*"

syn match rdnaDelimiter "[\[\]\(\)]"

syn match rdnaInteger "\<0[xX]\x\+\>"
syn match rdnaInteger "\<\d\+\>"
syn match rdnaInteger "\<0[oO]\o\+\>"

syn match rdnaLiteral "\<lit(\w\{-})"

syn match rdnaFloat "\<\d\+\."
syn match rdnaFloat "\<\d\+\.\d\+\>"
syn match rdnaFloat "\.\d\+\>"

syn match rdnaLabel "\<label_\w\{-}\(:\|\>\)"

syn match rdnaSGPR "\<s\[\d\+:\d\+\]"
syn match rdnaSGPR "\<s\d\+\>"
syn match rdnaSGPR "\[s\d\+\(\s*,\s*s\d\+\)*\]"

syn match rdnaSALU "\<s_\w\{-}\>"

syn match rdnaVGPR "\[v\d\+\(\s*,\s*v\d\+\)*\]"
syn match rdnaVGPR "\<v\d\+\>"
syn match rdnaVGPR "\<v\[\d\+:\d\+\]"

syn match rdnaVALU "\<v_\w\{-}\>"

if !exists("b:current_syntax")
    let b:current_syntax = "rdna"
endif
