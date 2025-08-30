needs hal/vreg lib/bm
unit mem/kv

: kvtbl,
  alignhere dup dup 4* r! 2* 4+ allot@ ( ... n n a ) \ V1=off
  !+ swap 0 do ( ... k v a ) tuck +{>V1} ! !+ loop rdrop drop ;

: kv@, ( -- notfoundjmp )
  R2) A>) !, A) S>) @+, \ W=key A=tbl+4 S=cnt R2=tbl
  idx, ifz, R2) @, W) S>) +, 2 i) S>) <<, W) &) S>) +, S) 4 +) @, ;

code kv@ ( tbl key -- ?val f )
  PSP) A>) @+, kv@, dup, 1 i) @, exit, then 0 i) @, exit,
: kv@# kv@ not ?abort"key not found" ;

0 value pslvl
: kvtbl[ ( -- ) scnt to pslvl ;
: ]kvtbl ( ... "name" -- )
  create scnt pslvl - ( ... n ) 2/ kvtbl, ;
: ?kvexec ( tbl key -- f ) kv@ if execute 1 else 0 then ;
