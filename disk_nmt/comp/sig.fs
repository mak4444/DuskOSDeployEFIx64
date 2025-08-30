\ this "needs" below is for the "common signatures" part, not actually needed
\ by comp/sig.
needs io/drive io/stream fs/core drv/timer
needs lib/type lib/tagl
unit comp/sig

:category Signature drop 4 ;
  @+ swap @+ ( incnt a-4 outcnt )
  ."IN: " swap 4+ rot 0 do @+ .type spc> loop ( outcnt a )
  ."OUT: " swap ?dup if 1- 0 do @+ .type spc> loop @ .type else drop then ;
  drop 32b) ;

: signaturetype ( ... n ... n -- type )
  here# >r Signature , dup , 0 , 0 , ( ... n ... n ) \ V1=type
  0 do , loop ( ... n )
  dup r@ 8+ ! 0 do , loop ( ) r> ;

: sigcounts 4+ @+ swap @ ;
: siginputs 16 + ;
: sigoutputs 4+ @+ 4* + 8+ ;
:~ swap 12 + ! ;
: varargs! 1 ~ ;
: fixedargs! 0 ~ ;
: varargs? 12 + @ ;

:~ ' n"SIGT" rot addtag ;
: annotate@ signaturetype dup ~ ;
: annotate annotate@ drop ;
: annotate< signaturetype begin dup ~ eol? until drop ;
: findannotated ( name -- ?sig xt-or-0 )
  sysdict find dup if
    dup n"SIGT" findtag if swap else drop 0 then then ;

\ common signatures
0 0 annotate< abort quit noop
0 Byte 1 annotate emit
0 String DWord 2 annotate rtype
0 String 1 annotate stype
0 DWord 1 annotate< . .x .x2 .x1
0 AnyPtr DWord DWord 3 annotate< cfill wfill fill
0 AnyPtr AnyPtr DWord 3 annotate< cmove wmove move
DWord 1 AnyPtr 1 annotate< le@ wle@ be@ wbe@
0 DWord AnyPtr 2 annotate< le! wle! be! wbe!
Drive pointertype const DrivePtr
0 DWord AnyPtr DrivePtr 3 annotate< readsector writesector
Stream pointertype const StreamPtr
DWord 1 AnyPtr DWord StreamPtr 3 annotate< read write
0 StreamPtr 1 annotate close
0 StreamPtr dup 2 annotate spit
DWord 1 StreamPtr 1 annotate getc
0 StreamPtr Byte 2 annotate putc
File pointertype const FilePtr
FilePtr 1 String 1 annotate openpath
0 FilePtr 1 annotate flush
0 DWord FilePtr 2 annotate seek
DWord 1 0 annotate ticks
0 0 annotate snooze
DWord 1 DWord dup 2 annotate< elapsedus? elapsedms?
0 DWord 1 annotate< waitus waitms
