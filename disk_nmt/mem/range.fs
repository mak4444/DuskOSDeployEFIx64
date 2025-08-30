needs hal/opq
unit mem/range

: rtrim[] ( a u n -- a u ) - max0 ;
: ltrim[] ( a u n -- a u ) tuck - max0 rot> + swap ;

: cmove- ( src dst u -- )
  rot> over - >r over + swap 0 do ( a ) \ V1=delta
    1- dup c@ over V1 + c! loop drop rdrop ;
: rslide+ ( by a u -- ) rot> tuck + ( u src dst ) rot cmove- ;

: _bounds, ( a u -- lo hi ) W) MOD) (sz i) *, PSP) +, ;
code bounds[] 32b _bounds, exit,
code wbounds[] 16b _bounds, exit,
code cbounds[] 8b _bounds, exit,

: cintersect[] ( a1 u1 a2 u2 -- ?a u )
  cbounds[] >r rot> cbounds[] >r ( a2 a1 ) \ V1=a2hi V2=a1hi
  max r> r> min ( alo ahi ) 2dup < if over - else 2drop 0 then ;

: _, ( a u -- )
  1 i) -, _bounds, PSP) A>) @, S) &) !, nip, \ A=lo S=hi
  [compile] begin S) &) A>) >=) if, drop, exit, [compile] then
    A) MOD) @, S) MOD) @!,
    A) MOD) !+,
    W) MOD) (sz i) S>) -,
  [compile] again ;
code swap[] 32b _, exit,
code wswap[] 16b _, exit,
code cswap[] 8b _, exit,

: split[] ( a u idx -- alo ulo ahi uhi )
  over min tuck - ( alo ulo uhi )
  >r 2dup + r> ;
