" ABB Safety XML
" Language: XML
" Maintainer: Patrick Knosowski <knosowski@graeffrobotics.de>
" Version: 0.0.1
" Last Change: 31. Dec 2026
" Credits:
"

let s:keepcpo= &cpo
set cpo&vim

au! filetypedetect BufNewFile,BufRead *.sxml setf xml

let &cpo = s:keepcpo
unlet s:keepcpo

