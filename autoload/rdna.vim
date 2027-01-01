" Language: AMD RDNA ISA
" Maintainer: Erik S. V. Jansson <caffeineviking@gmail.com>

let s:register = '\c\<\%(\%(s\|v\|ttmp\)\%(\d\+\>\|\[\d\+\%(:\d\+\)\?\]\)'
    \ . '\|\%(vcc\|exec\|flat_scratch\|xnack_mask\|tba\|tma\)\%(_lo\|_hi\)\?\>'
    \ . '\|\%(m0\|scc\)\>\)'
let s:comment = '//\|;\|/\*'
let s:name = '[.$@]\?\h[[:alnum:]_.$@]*'
" Leaves out metadata keys, which also end with a colon, e.g. .sgpr_count:
let s:label = '\C^\s*\zs\%(\.\u\|[$@]\|\h\)[[:alnum:]_.$@]*:\ze\%(\s\|$\)'

" Instructions that write exec without having it as an operand.
let s:writes_exec = '\c\<\%(s_\w*\%(saveexec\|wrexec\)_\w*\|v_cmpx_\w*\|s_subvector_loop_\w*\)\>'
" Instructions where the first operand is a source.
let s:writes_none = '\c^\%(\w*_store\%(_\w*\)\?'
    \ . '\|s_\%(cmp\|cmpk\|bitcmp[01]\)_\w*\|s_c\?branch\w*\|s_\%(setpc\|rfe\)_\w*'
    \ . '\|s_\%(wait\|barrier\|sleep\|prefetch\|atc_probe\|ttracedata\)\w*'
    \ . '\|s_\%(alloc_vgpr\|buffer_prefetch_data\|dcache_\w*\)\)$'
" Data share instructions are the opposite, only these write a register.
let s:writes_ds = '\c_rtn\|^ds_\%(load\|read\|consume\|append\|b\?permute\|swizzle\|ordered\|direct\|param\)'
" Atomics only write a register when asked to return the previous value.
let s:returns = '\c\<\%(glc\|TH_ATOMIC_\w*RETURN\)\>'
" Instructions where the second operand is a destination as well.
let s:writes_two = '\c^\%(v_\%(add\|sub\|subrev\|mad\)_co_\|v_div_scale_\|v_mad_[iu]64_[iu]32'
    \ . '\|v_swap\|ds_bvh_stack_\|\%(image_\)\?bvh\%(8\|_dual\)_intersect_ray\)'

" Gives the kind of register and the range it covers, e.g. v[3:5] is ['v', 3, 5].
func! s:Parse(token)
    let token = tolower(a:token)
    let kind = matchstr(token, '^\%(ttmp\|s\|v\)\ze[0-9[]')
    if kind !=# ''
        let first = str2nr(matchstr(token, '\d\+', len(kind)))
        let last = matchstr(token, ':\zs\d\+')
        return [kind, first, last ==# '' ? first : str2nr(last)]
    endif
    let half = matchstr(token, '_\%(lo\|hi\)$')
    let kind = half ==# '' ? token : token[:-4]
    return [kind, half ==# '_hi', half !=# '_lo']
endfunc

func! s:Overlaps(a, b)
    return a:a[0] ==# a:b[0] && a:a[1] <= a:b[2] && a:b[1] <= a:a[2]
endfunc

func! s:Code(line)
    let end = match(a:line, s:comment)
    return end < 0 ? a:line : strpart(a:line, 0, end)
endfunc

" Gives [text, start] for the match that is under the cursor, or ['', -1].
func! s:UnderCursor(pattern)
    let code = s:Code(getline('.'))
    let column = col('.') - 1
    let end = 0
    while 1
        let [text, start, end] = matchstrpos(code, a:pattern, end)
        if start < 0 || start > column
            return ['', -1]
        elseif column < end
            return [text, start]
        endif
    endwhile
endfunc

" Every distinct way that registers are written in this buffer.
func! s:Tokens()
    if get(b:, 'rdna_tick', -1) != b:changedtick
        let found = {}
        for line in getline(1, '$')
            let code = s:Code(line)
            let [text, start, end] = matchstrpos(code, s:register)
            while start >= 0
                let found[tolower(text)] = 1
                let [text, start, end] = matchstrpos(code, s:register, end)
            endwhile
        endfor
        let b:rdna_tokens = keys(found)
        let b:rdna_tick = b:changedtick
    endif
    return b:rdna_tokens
endfunc

" Gives a pattern for everything that overlaps with the register.
func! s:Pattern(register)
    let tokens = filter(copy(s:Tokens()), 's:Overlaps(a:register, s:Parse(v:val))')
    call map(sort(tokens), 'escape(v:val, "[]") . (v:val =~# "]$" ? "" : "\\>")')
    return '\c\<\%(' . join(tokens, '\|') . '\)'
endfunc

" Gives the [register, start] of everything that the line writes to.
func! s:Writes(line)
    let code = s:Code(a:line)
    let writes = []
    let begin = 0
    while begin >= 0
        let next = match(code, '::', begin)
        let part = next < 0 ? code : strpart(code, 0, next)
        let [name, start, end] = matchstrpos(part, '^\s*\%(' . s:name . ':\s\+\)\?\zs\h\w*', begin)
        let begin = next < 0 ? -1 : next + 2
        if start < 0
            continue
        endif
        if name =~# s:writes_exec
            call add(writes, [s:Parse('exec'), start])
        endif
        let operands = name =~# s:writes_two ? 2 : 1
        if name =~# s:writes_none
            let operands = 0
        elseif name =~? '^ds_' && name !~# s:writes_ds
            let operands = 0
        elseif name =~? '_atomic_' && part !~# s:returns
            let operands = 0
        elseif name =~? '^v_cmpx_' && strpart(part, end) !~? '^\s*exec'
            let operands = 0
        endif
        while operands > 0
            let [operand, from, end] = matchstrpos(part, '\%(\[[^]]*\]\|([^)]*)\|[^,[(]\)\+', end)
            if from < 0
                break
            endif
            let [text, start, stop] = matchstrpos(operand, s:register)
            while start >= 0
                call add(writes, [s:Parse(text), from + start])
                let [text, start, stop] = matchstrpos(operand, s:register, stop)
            endwhile
            let operands -= 1
        endwhile
    endwhile
    return writes
endfunc

func! s:LastWrite(token)
    let register = s:Parse(a:token)
    let pattern = s:Pattern(register)
    if register[0] ==# 'exec'
        let pattern .= '\|' . s:writes_exec
    endif
    let view = winsaveview()
    call cursor(line('.'), 1)
    while search(pattern, 'bW') > 0
        for [written, start] in s:Writes(getline('.'))
            if s:Overlaps(register, written)
                let target = [line('.'), start + 1]
                call winrestview(view)
                normal! m'
                call cursor(target)
                return
            endif
        endfor
        call cursor(line('.'), 1)
    endwhile
    call winrestview(view)
    echo 'No write to ' . a:token . ' above, it might be an input to the shader'
endfunc

func! s:Define(name)
    let name = '\V' . escape(a:name, '\') . '\m'
    return a:name !=# '' && search('\C^\s*\%(\zs' . name . ':\%(\s\|$\)'
        \ . '\|\.\%(set\|equ\|equiv\|macro\)\s\+\zs' . name . '[[:alnum:]_.$@]\@!'
        \ . '\|\zs' . name . '\s*=\)', 'csw') > 0
endfunc

func! rdna#Definition()
    let token = s:UnderCursor(s:register)[0]
    if token !=# ''
        return s:LastWrite(token)
    endif
    " Anywhere else on a branch goes to the label that it branches to.
    let target = matchstr(s:Code(getline('.')),
        \ '\c\<s_\%(c\?branch\|call\|subvector_loop\)\w*\s\+\%(.*,\s*\)\?\zs' . s:name)
    if !s:Define(s:UnderCursor(s:name)[0]) && !s:Define(target)
        normal! gd
    endif
endfunc

" Gives the keys for searching, so that n, N and 'hlsearch' work as usual.
func! rdna#Search(key)
    let [token, start] = s:UnderCursor(s:register)
    if token ==# ''
        return a:key
    endif
    return ":\<C-u>call cursor(" . line('.') . ',' . (start + 1) . ")\<CR>"
        \ . v:count1 . (a:key ==# '*' ? '/' : '?') . s:Pattern(s:Parse(token)) . "\<CR>"
endfunc

func! rdna#Label(flags, count)
    normal! m'
    for i in range(a:count)
        if search(s:label, a:flags) == 0
            break
        endif
    endfor
endfunc
