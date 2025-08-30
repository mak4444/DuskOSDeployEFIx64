needs io/key drv/efi/grid
efigrid$
' gridrtype console!
:realias promptforkey pos cursor! ;

1 showprogress !
needs io/kbd io/prompt lib/diag io/grid drv/efi/kbd
newefikbd !{>keyboard}
' kbd?key ' ?key realias
prompt$

needs drv/efi/gop
gop$

needs drv/efi/timer mem/malloc drv/efi/kbdex
' efiidle ' idle realias

: nkckey begin keyboard ?nkc not while repeat ;

: tkey nkckey $ff and ;

' tkey &key !

: uztype absaddr OutputString ;

' openpath "TO _OPEN-FILE" evaluate
' close    "TO CLOSE-FILE-DROP" evaluate
' read     "TO _READ-FILE" evaluate
' getc     "TO READ-CHAR" evaluate
' malloc   "TO MALLOC" evaluate
' free   "TO FREEDROP" evaluate
' uztype   "TO UZTYPE" evaluate
' ReadKeyStrokeEx "RRKK" >spf

: SSetCursorPosition swap SetCursorPosition ;
' SSetCursorPosition "->DEFER SETXY0" evaluate
COLS "VALUE COLS" evaluate
LINES "VALUE ROWS" evaluate
' SetAttribute "->DEFER SETCOLOR" evaluate
' EnableCursor "ENABLECURSOR" >spf
' interpret[] "DUCK" >spf

' ReadKeyStrokeEx "RRKK" >spf

"home/sh.fs" loadpath

."Dusk OS\n spf -- like ansi Forth\n" .free nl>
DisableWatchdog
:realias idle 100 Stall ;
0 showprogress !
