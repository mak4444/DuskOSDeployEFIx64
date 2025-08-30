needs lib/str fs/core io/stream asm/uxntal emul/varvara
unit gr/turye

create rom( $100 allot0 ' uxntalhere exec<< gr/turye.tal
here const )rom
: rom[] rom( )rom over - ;
"src/buf" findLabel# const src/buf
"data/widths" findLabel# const data/widths
: turye[] data/widths rom( + $2100 ;
: turyeload ( path -- )
  dup str>zstr src/buf rom( + zmove drop ( path )
  openpath dup turye[] rot read# close ;
"data/font/sans12.uf2" turyeload

: turyesave ( -- )
  src/buf rom( + z[] []>str ( path )
  openpath dup turye[] rot write# close ;

: turye ( -- )
  varvara#
  rom[] uxn swap cmove
  runloop
  uxn data/widths + turye[] cmove ;
: turye<< word turyeload turye ;
