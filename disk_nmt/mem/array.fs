needs lib/bm lib/struct mem/range mem/malloc
unit mem/array

struct Array
  fields ptr cnt elemsz alloc
endstruct

: _' ( idx array -- a ) W@A *{>elemsz} +{>ptr A} ;
: _inbounds? ( idx array -- f ) cnt < ;
: _#bounds _inbounds? not ?abort"array bounds error" ;
: get' ( idx array -- a ) 2dup _#bounds _' ;
: _'end ( array -- a ) bi cnt | _' ;
: get ( idx array -- n ) get' @ ;
: _?alloc ( cnt array -- )
  tuck W@A +{>cnt} *{>elemsz A} ( array minalloc )
  @{>alloc A} over < if ( array newalloc )
    2* dup !{>alloc A} @{>ptr A} ( array newalloc ptr )
    swap realloc swap !{>ptr} ( )
    else 2drop then ;
: append ( cnt array -- a )
  2dup _?alloc
  dup _'end ( cnt array a )
  rot> +{>cnt !} ( a ) ;
: insert ( cnt idx array -- a ) >r \ V1=self
  over V1 _?alloc
  dup V1 _inbounds? if ( cnt idx )
    V1 get' >r dup V1 *{>elemsz} ( cnt by ) \ V2=src
    V1 _'end V2 - ( cnt by u )
    V2 swap rslide+ ( cnt )
    @A{>V1} +{>cnt !A} r> rdrop ( a )
    else drop r> append then ;
: delete ( cnt idx array -- ) >r \ V1=self
  over bool over V1 _inbounds? and if
    2dup + V1 cnt < if ( cnt idx )
      V1 get' dup >r over V1 *{>elemsz} + ( cnt src ) \ V2=dst
      V1 _'end over - ( cnt src u )
      r> swap cmove ( cnt )
      r> -{>cnt !}
      else nip r> !{>cnt} then
    else 2drop rdrop then ( ) ;
: empty ( array -- ) !{>cnt #0} ;
: newarray ( elemsz allotcnt -- array )
  over * dup malloc here >r , 0 , swap , , r> ;
