needs hal/vreg hal/instr lib/wordtbl gr/color gr/buf
unit gr/rdwr

\ A=buf -- W=color
:~ ( mask shift -- ) A) &) @, i) A>) >>, i) &, ;
: rd1l, 1 1 ~ ; : rd2l, 3 2 ~ ; : rd4l, $f 4 ~ ;
:~ ( shift -- ) A) &) @, dup i) A>) <<, 32 swap- i) >>, ;
: rd1h, 1 ~ ; : rd2h, 2 ~ ; : rd4h, 4 ~ ;

\ A=buf R1=idx -- A=buf R1=idx
: ?skip2h,
  $f i) R1>) &, ifnz,
    R1) &) A>) <<, R1) &) A>) <<, [compile] then ;

: ?skip4l,
  7 i) R1>) &, ifnz,
    2 i) R1>) <<, R1) &) A>) >>, 2 i) R1>) >>, [compile] then ;

\ S=buf W=color -- S=buf
:~ ( shift -- ) dup i) S>) >>, 32 swap- i) <<, W) &) S>) |, ;
: wr1l, 1 ~ ; : wr2l, 2 ~ ; : wr4l, 4 ~ ;
:~ ( shift -- ) i) S>) <<, W) &) S>) |, ;
: wr1h, 1 ~ ; : wr2h, 2 ~ ; : wr4h, 4 ~ ;

\ S=output buf W=dst buf R1=idx -- S=mixed buf
: mix2h,
  1 i) R1>) <<,
  R1) &) <<, R1) &) >>,
  32 i) R1>) swap-, R1) &) S>) <<,
  W) &) S>) |, ;

: mix4l,
  2 i) R1>) <<,
  R1) &) >>, R1) &) <<,
  32 i) R1>) swap-, R1) &) S>) >>,
  W) &) S>) |, ;

\ R1=Xpos -- S=trimmed buf R1=idx
: ?trim2h, ( addrop -- )
  0 i) S>) @, $f i) R1>) &, ifnz,
    swap S>) @,
    16 i) R1>) swap-,
    R1) &) S>) >>, R1) &) S>) >>,
    16 i) R1>) swap-, [compile] then ;

: ?trim4l, ( addrop -- )
  0 i) S>) @, 7 i) R1>) &, ifnz,
    swap S>) @,
    8 i) R1>) swap-, 2 i) R1>) <<,
    R1) &) S>) <<,
    2 i) R1>) >>, 8 i) R1>) swap-, [compile] then ;

code 3dup
  -12 ps+, PSP) 8 +) !,
  PSP) 12 +) S>) @, PSP) S>) !,
  PSP) 16 +) S>) @, PSP) 4 +) S>) !, exit,

: TODO abort"gr/buf pixel TODO" ;
wordtbl[ ( col x a -- )
' TODO
' TODO
' TODO
code> \ 2BPPH
  3 inv i) &, W) S>) @, A) &) !,
  PSP) R1>) @, A) ?trim2h,
  ( col idx junk A=a S=buf R1=idx )
  PSP) 4 +) @, 3 i) &, wr2h,
  PSP) R1>) @, 1 i) R1>) +,
  $f i) R1>) &, ifnz, A) @, mix2h, then A) S>) !,
  PSP) 8 +) @, 12 ps+, exit,
code> \ 4BPPL
  3 inv i) &, W) S>) @, A) &) !,
  PSP) R1>) @, A) ?trim4l,
  ( col idx junk A=a S=buf R1=idx )
  PSP) 4 +) @, $f i) &, wr4l,
  PSP) R1>) @, 1 i) R1>) +,
  7 i) R1>) &, ifnz, A) @, mix4l, then A) S>) !,
  PSP) 8 +) @, 12 ps+, exit,
' TODO
:> nip c! ;
:> nip w! ;
' TODO
:> nip ! ;
]wordtbl _
: pixel! ( color x y pb -- )
  >r 3dup r@ xyaddr _ @{>depth A} depth>idx wexec
  1 1 r> invalidate drop ;

wordtbl[ ( x a -- col )
' TODO
' TODO
' TODO
code> 3 inv i) &, W) A>) @, PSP) R1>) @+, ?skip2h, rd2h, exit,
code> 3 inv i) &, W) A>) @, PSP) R1>) @+, ?skip4l, rd4l, exit,
' TODO
:> nip c@ ;
:> nip w@ ;
' TODO
:> nip @ ;
]wordtbl _
: pixel@ ( x y pb -- color )
  xyaddr _ @{>depth A} depth>idx wexec ;
