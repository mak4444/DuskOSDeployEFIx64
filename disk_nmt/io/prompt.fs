needs io/key
unit io/prompt

$80 const LNSZ
create in( LNSZ allot
here const )in
create PTR in( ,
: ptr PTR @ ;

: bs? bi BS = | $7f = or ;
: cr>lf dup CR = if drop LF then ;
\ only emit c if it's within the visible ascii range
: emitv ( c -- ) dup SPC - $5f < if emit else drop then ;

: lntype ( c -- f )
  dup bs? if ( c )
    drop ptr in( > if -1 PTR +! BS emit then spc> BS emit 0
  else ( c ) \ non-BS
    cr>lf )in ptr - 1 = if drop LF then ( c )
    dup emitv dup ptr c!+ PTR ! SPC < then ;
: typeline ( -- ?a u-or-0 )
  in( PTR ! begin key lntype until
  ptr 1- c@ ESC = if 0 else in( dup ptr swap- then ;
: prompt begin ." ok\n" typeline nl> ?dup until ;

:~ ['] prompt NEXTIN< ! 0 INSZ ! ;
\ we have a read loop, we can have regular abort.
: prompt$ ['] ~ addquithook ['] (abort) ABORTPTR ! ;
