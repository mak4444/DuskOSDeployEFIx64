unit lib/type

4 const MAXTYPESZ

\ category structure:
\ +00 typesz word
\ +04 printer word
\ +08 type) word
\ +0c name (not a pointer)
: typesz ( type -- n ) @+ @ execute ;
: .category ( type -- ) @ 8+ 4+ stype ;
variable lvl
:~ @+ 4+ @ ."(" execute .")" ;
: .type ( type -- )
  dup .category lvl @ 2 > if drop ."..." else 1 lvl +! ~ -1 lvl +! then ;
: type) ( halop type -- halop ) @+ 8+ @ execute ;

: :category word >r :> :> :> r@ NEXTWORD ! create rot , swap , , r> s, ;
: category @ ;

:category Untyped drop 0 ; drop ; halerr ;
:category Integer @ ; @+ . @ if 'S' emit then ;
  @ case 1 = of 8b) endof 2 = of 16b) endof 4 = of 32b) endof halerr endcase ;
:category Pointer drop 4 ; @ .type ; drop 32b) ;
:category Array @+ typesz swap @ * ; @+ .type ',' emit @ . ; drop &) ;

: untyped here# Untyped , ;
: forwardtype untyped MAXTYPESZ 4* allot ;
: integertype here# Integer , swap , swap , ;
: pointertype here# Pointer , swap , ;
: arraytype here# Array , swap , swap , ;

: addtype n"TYPE" tag, code litn exit, ;
: findtype n"TYPE" swap sysdict findtagged dup if e>xt execute then ;
: repeatword CURWORD @ NEXTWORD ! ;
: ?addtype word findtype ?dup if MAXTYPESZ move else repeatword addtype then ;

untyped addtype Void
0 4 integertype addtype DWord
0 2 integertype addtype Word
0 1 integertype addtype Byte
Byte pointertype addtype String
Void pointertype addtype AnyPtr

: cat# over @ <> ?abort"unexpected type" ;
: intsigned? Integer cat# 8+ @ ;
: reftype 4+ @ ;
: arraycount Array cat# 8+ @ ;
: typealign typesz 4 min dup 3 = if 1+ then align ;
