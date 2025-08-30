needs lib/struct fs/core
unit mem/pool

struct Pool
  fields poolbuf chunktbl chunksz chunkcnt
endstruct

extends File struct PoolFile
  fields pool chunkidx
endstruct

$ff const FREE
$fe const EOC

: newmempool ( chunksz chunkcnt -- pool )
  dup EOC >= ?abort"pool chunksz exceeds limit"
  alignhere 2dup * allot@ ( chunksz cnt buf )
  over allot@ ( chunksz cnt buf tbl )
  here# >r swap , , swap , , ( )
  r@ chunktbl r@ chunkcnt -1 cfill r> ;

: chunk' ( idx pool -- a ) bi poolbuf | chunksz rot * + ;
: tbl' ( idx pool -- a ) chunktbl + ;
: allocchunk ( pool -- ?idx f )
  FREE over bi chunktbl | chunkcnt cidx if ( pool idx )
    tuck swap tbl' EOC swap c! 1 else drop 0 then ;

: notfree# ( n -- n ) dup FREE = ?abort"messed up pool operation" ;
: eoc' ( idx pool -- a )
  begin tuck tbl' dup c@ notfree# EOC <> while ( pool a )
    c@ swap repeat nip ;
: growchain ( idx pool -- f )
  tuck eoc' swap allocchunk if swap c! 1 else drop 0 then ;

: releasechain ( idx pool -- )
  begin tuck tbl' dup c@ FREE rot c! ( pool idx ) swap over EOC = until 2drop ;

: ?nextchunk ( idx pool -- ?idx f )
  tbl' c@ notfree# dup EOC = if drop 0 else 1 then ;

: chaincnt ( idx pool -- n )
  over EOC = if 2drop 0 exit then
  1 rot> begin ( n idx pool ) tuck ?nextchunk while ( n pool idx )
    swap rot 1+ rot> repeat ( n pool ) drop ;

: accomodatesize ( sz idx pool -- f )
  >r dup r@ chaincnt rot r@ chunksz /+ ( idx cnt tgtcnt )
  2dup >= if 2drop drop rdrop 1 else
    swap- r> swap 0 do ( idx pool )
      2dup growchain not if break then loop ( idx pool )
    2drop broke? not then ;

: chunkref ( file -- idx pool ) bi chunkidx | pool ;
: _place ( file -- ?a n-or-0 )
  dup chunkidx EOC = if drop 0 exit then
  r! maxn if ( ) \ V1=file
    r@ pos r@ pool chunksz /mod ( r q )
    r@ chunkref rot 0 do ( r idx pool )
      tuck ?nextchunk not if break then ( r pool idx ) swap loop
    broke? if ( r pool ) 2drop 0 exit then ( r idx pool )
    chunk' over + ( r a )
    r> pool chunksz rot -
    else rdrop then ;

: _resize ( sz file -- )
  dup chunkidx EOC = if
    dup pool allocchunk not if 2drop exit then ( sz file idx )
    over to chunkidx then ( sz file )
  2dup chunkref accomodatesize if to size else 2drop then ;

: _close ( file -- )
  dup chunkidx EOC <> if dup chunkref releasechain then ( file )
  0 over to used?
  0 over to size
  0 over to pos
  EOC swap to chunkidx ;

variable files
: newpoolfile ( pool -- file )
  files lladd
  ['] _place newfilestruct >r
  ['] drop r@ to dirty!
  ['] _resize r@ to resize
  ['] _close r@ to close
  ['] drop r@ to flush ( pool )
  , EOC , r> ;

: ?unusedfile ( -- file-or-0 )
  files @ begin dup while dup 4+ used? while @ repeat 4+ then ;
: getpoolfile ( pool -- file )
  ?unusedfile ?dup if tuck to pool 1 over to used? else newpoolfile then ;

256 64 newmempool const syspool
