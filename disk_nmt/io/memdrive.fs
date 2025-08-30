needs lib/bm io/drive
unit io/memdrive

extends Drive struct MemDrive
  reference buf(
endstruct
: bufsz ( self -- n ) W@A seccnt *{>secsz A} ;
: )buf ( self -- a ) bi buf( | bufsz + ;
: _addr ( sec self -- a ) >r
  @A{>V1} *{>secsz A} r@ buf( +
  r> )buf over <= if abort"sector out of range" then ;
: _sec@ ( sec dst self -- ) >r
  swap r@ _addr swap ( src dst ) r> secsz cmove ;
: _sec! ( sec src self -- ) >r
    swap r@ _addr ( src dst ) r> secsz cmove ;

: newmemdrive ( secsz seccnt -- drv )
  dip dip ['] _sec@ ['] _sec! | | newdrive
  dup bufsz allot ;
