needs lib/bm lib/struct mem/here
unit mem/malloc

struct Buf
  4 skip \ First field is LL next
  fields size used
  reference buf
endstruct

: newbuf ( sz -- buf ) herefree# here# 0 , over , 0 , swap realallot ;
\ Find an unused buffer with a size >= "sz".
: findbuf ( sz self -- buf-or-0 ) swap >r \ V1=sz
  begin dup while ( buf )
  dup W@A used @{>size A} V1 < or while @ repeat then ( buf-or-0 )
  rdrop ;

variable _root

: malloc ( sz -- a )
  dup _root @ findbuf ?dup if nip
    else newbuf dup _root llappend then ( buf )
  dup !{>used #1} buf ( a ) ;

: free ( a -- ) Buf typesz - !{>used #0} ;

: realloc ( a sz -- a )
  over Buf typesz - ( a sz buf )
  size 2dup > if ( a sz oldsz )
    swap malloc ( src oldsz dst ) tuck >r cmove r>
    else 2drop then ( a ) ;
