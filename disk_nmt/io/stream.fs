needs lib/bm lib/str
unit io/stream

struct Stream
  method readbuf ( n st -- a? read-n )
  method writebuf ( a n st -- written-n )
  method close ( st -- )
endstruct
0 value _current
0 value _readsz
: _next< ( -- ?a u ) _readsz _current readbuf ;
:~  ( w st -- st )
  @!{>_current} >r @{'INPTR} >r @!{'INSZ #0} >r ['] _next< @!{'NEXTIN<} >r ( w )
  execute r> !{'NEXTIN<} r> !{'INSZ} r> !{'INPTR} r> @!{>_current} ;
: exec< !{>_readsz #-1} ~ close ;
: exec1< !{>_readsz #1} ~ drop ;
: interpretstream ['] interpret swap exec< ;

: ioerr abort"I/O error" ;
: ?ioerr if ioerr then ;

: write ( a n st -- written-n ) >r r! \ V1=st V2=n
  begin ( a n ) dup while
    2dup V1 writebuf ?dup while
    ( a n written-n ) tuck - ( a written-n new-n ) swap +{P+4 !} ( a+n n )
  repeat then ( a n )
  r> swap- nip rdrop ;
: write# ( a n st -- ) over >r write r> <> ?ioerr ;
: read ( a n st -- read-n ) >r r! \ V1=st V2=n
  begin ( a n ) dup while
    2dup V1 readbuf ?dup while ( a n dst src read-n )
    r! rot swap cmove ( a n ) \ V3=read-n
    swap-{>V3} ( a new-n ) r> +{P+4 !} ( a+n n )
  repeat ( a n dst ) drop then ( a n )
  r> swap- nip rdrop ;
: read# ( a n st -- ) over >r read r> <> ?ioerr ;
: getc ( st -- c ) 1 swap readbuf if c@ else EOF then ;
: putc ( c st -- ) swap c[] rot writebuf not ?ioerr ;
: gets ( n st -- str ) over dup 1+ strallot r! c!+ rot> read# r> ;
: puts ( str st -- ) swap c@+ rot write# ;

: readline< ( -- ?a ?u f )
  in< dup EOF = if drop 0 exit then ( c )
  newstr STR_MAXSZ 1- 0 do ( c a )
    ={P+4 #LF} ={P+8 #EOF} or if break then ( c a )
    c!+ in< swap loop ( c a ) nip endstr c@+ 1 ;
: readline<# readline< not if abort"line expected" then ;

: readline ( st -- ?a ?u f ) ['] readline< swap exec1< ;
: readline# ( st -- a u ) ['] readline<# swap exec1< ;
: spitn ( n dst st -- )
  >r >r begin ( n ) \ V1=st V2=dst
    ?dup while
    dup V1 readbuf ?dup while ( n a read-n )
    tuck V2 write# - repeat ( n ) drop then ( )
  2rdrop ;
: spit -1 rot> spitn ;
: spitclose tuck spit close ;
: spitcloseboth 2dup spit close close ;

variable self
:~ @{'self} write# ;
: capture ( w st -- )
  self @! >r
  ['] ~ RTYPE @! >r
  execute
  r> RTYPE ! r> self ! ;

: newstream ( 'readbuf 'writebuf -- stream ) here# rot , swap , ['] drop , ;

:> 2drop 0 ; :> drop nip ; newstream const nullstream
' ioerr :> drop tuck cmoveallot ; newstream const herestream
' ioerr :> drop tuck rtype ; newstream const console
