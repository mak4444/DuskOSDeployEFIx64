needs lib/type lib/str
unit lib/struct

:~ ( ll -- )
  dup @ ?dup if ~ .", " then
  dup entryname[] rtype spc> e>xt dup 4+ @ ."+" . spc> @ .type ;
:category Structure 4+ @ ; 8+ @ ?dup if ~ then ; drop &) ;
12 adder structfields

variable cur
variable cure
variable ext
variable absbase
: absstruct? absbase @ bool ;
: cur# cur @ ?dup not ?abort"no active struct" ;
: curoff cur# 8+ ;
: skip ( n -- ) curoff +! ;
: skipto ( n -- ) absbase @ + curoff ! ;
: extends run1 ext ! ;
: containsstruct? ( s tgt -- f )
  swap begin ?dup while 2dup <> while reftype repeat drop 1 else 0 then nip ;
: findfield structfields find dup if @+ swap @ 1 then ;
: structtype ( extends -- type )
  here# cur ! Structure ,
  dup if dup , 8+ 8 cmoveallot else , 0 , 0 , then cur @ ;
: struct 0 ext @! structtype addtype sysdict cure ! 0 absbase ! ;
: absstruct struct dup absbase ! skip ;
: endstruct 0 cur ! ;
: addfield ( type -- field )
  cur# 12 + word entry ( type )
  dup typesz curoff dup @ rot> +! ( type off )
  here rot , swap , ;
: addalignedfield ( type -- field ) curoff @ over typealign skipto addfield ;
: structname cure @ entryname[] []>str ;
: genprefixedalias
  structname "." strcat CURWORD @ strcat NEXTWORD ! sysdict entryalias ;
: rel) @+ W) swap type) swap @ +) ;
: abs) @+ swap @ m) swap type) ;
: abs@, dup, abs) @, ;
: rel@, rel) @, ;
: abs!, abs) !, drop, ;
: rel!, PSP) S>) @+, rel) S>) !, drop, ;
: xt@ absstruct? if ['] abs@, else ['] rel@, then ;
: xt! absstruct? if ['] abs!, else ['] rel!, then ;
:~ ( type -- )
  addfield repeatword here# >r dup , absstruct? , ( off )
  code> swap dup litn xt! bbr,
  code> swap dup xt! execute exit,
  code> swap dup litn xt@ bbr,
  code> swap xt@ execute exit,
  n"FILD" tag,
  r> getsetter, genprefixedalias ;
: field curoff @ align4# DWord ~ ;
: fieldw curoff @ align2# Word ~ ;
: fieldb Byte ~ ;
: fields begin field eol? until ;

: relbr, rel) brr, ;
: method ( -- )
  absstruct? ?abort"can't use methods in absstruct"
  curoff @ align4#
  DWord addfield repeatword ( type )
  code> swap dup litn xt! bbr,
  code> swap dup xt! execute exit,
  code> swap dup litn ['] relbr, bbr,
  code> swap rel) br,
  0 getsetter, genprefixedalias ;

: off+, i) +, ;
: xt@ absstruct? if ['] litn else ['] off+, then ;
: addrfield ( type -- )
  addfield repeatword here# >r 4+ @ dup , absstruct? , ( off )
  code> swap dup litn xt@ bbr,
  code> swap xt@ execute exit,
  n"MREF" tag, code findselector immediate
  r> ?scry,
  ( regular ) litn 0 FINDCOMPILER m) +n, ifnz,
  swap ( comp ) i) @, [compile] then
  exit, genprefixedalias ;
: reference Void addrfield ;
: array ( type n -- ) swap arraytype addrfield ;

:~ ( getter setter type -- )
  addfield repeatword 4+ @ ( off )
  absstruct? if
    code> >r tuck litn bbr,
    code> >r litn bbr,
  else
    code> >r tuck i) +, bbr,
    code> >r i) +, bbr,
  then
  code findselector
  to?, ifz, r> ( @ ) litn [compile] else r> ( ! ) litn [compile] then
  exit, genprefixedalias ;

: fieldwle ['] wle@ ['] wle! Word ~ ;
: fieldle ['] le@ ['] le! DWord ~ ;
: fieldwbe ['] wbe@ ['] wbe! Word ~ ;
: fieldbe ['] be@ ['] be! DWord ~ ;
