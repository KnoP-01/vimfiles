  function! <SID>KarelListDefinition() abort
    " list routines in qf
    if knop_extras#SearchPathForPatternNTimes('\v\c^\s*routine>','%','','krl')==0
      call setqflist([], ' ', {'items' : getqflist(), 'quickfixtextfunc' : 'KnopEraseQFPaths', 'nr': "$"})
      call knop_extras#OpenQf('karel',"don't format'")
    else
      call knop_extras#VerboseEcho("Nothing found.",1)
    endif
  endfunction " <SID>KrlListDefinition()

  nnoremap <buffer> <leader>f :call <SID>KarelListDefinition()<CR>
