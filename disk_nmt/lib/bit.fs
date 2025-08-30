needs hal/instr lib/math
unit lib/bit

code bitmask ( bit -- mask ) S) &) !, 1 i) @, S) &) <<, exit,

: bit? ( n bit -- f ) bitmask and bool ;
: bit1! ( n bit -- n ) bitmask or ;
: bit0! ( n bit -- n ) bitmask invand ;
: bitsplit ( n bit -- hi lo )
  2dup tuck rshift swap lshift ( n shift hi )
  rot> 32 swap- tuck lshift swap rshift ;

: bitflag 1 swap lshift const ;
: bitfield ( shift sz "name" -- )
  code> >r ( bits -- n )
    over ?dup if i) >>, then dup pow2 1- i) &, exit, ( shift sz )
  code> >r ( n bits -- ) ( shift sz )
    2dup pow2 1- swap lshift inv i) &,
    PSP) S>) @+,
    pow2 1- i) S>) &, ?dup if i) S>) <<, then
    S) &) |, exit,
  code findselector
  r> ( setter ) litn to?, ifz, r> ( regular ) i) @, [compile] then exit, ;
code sex8 ( n -- n ) 24 i) <<, 24 i) s>>, exit,
code sex16 ( n -- n ) 16 i) <<, 16 i) s>>, exit,

:~ ( n n -- ) S) &) &nf, ifnz, swap i) |, [compile] then ;
: swapbits8,
  S) &) !, $ff inv i) &,
  $80 $01 ~ $40 $02 ~ $20 $04 ~ $10 $08 ~
  $08 $10 ~ $04 $20 ~ $02 $40 ~ $01 $80 ~ ;
code swapbits8 swapbits8, exit,
