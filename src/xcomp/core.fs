needs lib/bm lib/str io/stream
unit fs/core

extends Stream struct File
  fields used? pos size
  method place  ( file -- ?a n-or-0 )
  method dirty! ( file -- )
  method resize ( sz file -- )
  method flush  ( file -- )
endstruct

: seek ( pos file -- ) W@A size min !{>pos A} ;
: maxn ( file -- n ) W@A pos -{>size A} max0 ;
: place# place ?dup not ?ioerr ;
: _readbuf ( n file -- a? n )
  tuck maxn min ( file n )
  over used? not over not or if 2drop 0 else ( file n )
    over place# rot min ( file a n )
    rot +{>pos !k} then ;
: _writebuf ( buf n file -- n )
  dup used? not ?ioerr
  r! W@A pos +{P} <={>size Ak} if r@ resize else drop then ( src n )
  r@ place dup if ( src n a n )
    rot min r! cmove r> @A{R} +{>pos A!k} r> dirty!
    else ( src n 0 ) nip nip rdrop then ;
: truncate ( file -- ) bi pos | resize ;
: _close ( file -- ) dup !{>used? #0} flush ;
: newfilestruct ( 'place -- file )
  ['] _readbuf ['] _writebuf newstream
  ['] _close over to close ( 'place file )
  1 ( used? ) , 0 ( pos ) , 0 ( size ) ,
  swap ( place ) , ['] ioerr dup , , ['] drop , ;

struct FS
  field files \ 4b next followed by file struct
  field tgtdrv
  method child
  method info
  method open
  method children
  method newfile
  method newdir
  method remove
endstruct

0 value bootfs
: bootfs! ( fs -- ) !{>bootfs} ;

create map 26 4* allot0
: c>mapkey ( c -- c ) upcase 'A' - dup 26 >= ?abort"invalid fs map key" ;
: mapfs ( fs c -- ) c>mapkey 4* map + ! ;
: pathfs ( path -- path fs-or-0 )
  W@A >={Ac #2} ={Ac +2 #':'} and if
    @{Ac +1} c>mapkey 4* map + @
    dip c@+ 2- swap 2+ swap []>str |
    else bootfs then ;
: pathfs# pathfs dup not ?abort"unmapped fs key" ;

: newcursor @{>files &} lladd ;
: ?reusefile ( fs -- ?file f )
  files begin ( fs ll )
    ?dup while dup 4+ used? while @ repeat
    4+ dup !{>used? #1} 1 else 0 then ;
: closeall ( fs -- ) files begin ( ll ) ?dup while dup 4+ close @ repeat ;

0 value lastpath \ last full path to be looked up
0 value lastdirid \ lastdirid to be looked into
0 value lastlookup \ the last name to be looked up
0 value tail? \ was the last lookup the tail of the path?
: lookuprel ( name dirid fs -- id-or-0 )
  >r swap !{>lastpath k} str>pool c@+ >r >r  \ V1=fs V2=u V3=a
  V2 not ?abort"empty path!"
  !{>tail? #0}
  begin ( dirid )
    !{>lastdirid k}
    '/' V3 V2 cidx not if !{>tail? #1} V2 then ( dirid idx )
    V3 1- 2dup c! ( dirid idx strname )
    swap 1+ +{>V3 !k} -{>V2 !} !{>lastlookup k} ( dirid strname )
    tuck c@ if V1 child dup bool else nip 1 then ( newid f )
    not V2 0< or until ( dirid )
  2rdrop rdrop ;
: lookup ( path -- ?id fs-or-0 )
  pathfs# over c@ if
    tuck 0 swap lookuprel dup if swap else nip then
    else nip 0 swap then ;
: res# not if lastpath stype spc> abort"path not found" then ;
: lookup# lookup dup res# ;
: lookuprel# lookuprel dup res# ;
: openpath lookup# open ;

: ensurepath ( path dirid fs -- id f )
  over >r r! lookuprel ?dup if 2rdrop 1 else ( ) \ V1=dirid V2=fs
    tail? if 2rdrop lastdirid 0 else ( )
      lastlookup lastdirid r@ newdir drop ( )
      lastpath r> r> swap ensurepath then then ;
:~ ( path w -- id fs )
  >r pathfs# r! 0 swap ensurepath if r> rdrop else ( id )
    r@ lastlookup rot r> r> execute swap then ;
: ensurefile ( path -- id fs ) ['] newfile ~ ;
: ensuredir ( path -- id fs ) ['] newdir ~ ;
: copyfile ( dstid dstfs srcid srcfs -- )
  open >r open r> 2dup size swap resize spitcloseboth ;
: ?child ( name dirid fs -- id 1 OR name dirid fs 0 )
  >r 2dup r@ child ?dup if rdrop nip nip 1 else r> 0 then ;
: copydir ( dstid dstfs srcid srcfs -- )
  rot >r rot >r r! children 0 do ( ... id ) \ V1=dstfs V2=dstid V3=srcfs
    dup V3 info nip dup stype nl> ( ... id dir? name )
    swap if ( ... id name )
      V2 V1 ?child not if newdir then
      ( ... srcid dstid ) V1 rot V3 copydir
    else ( ... id name )
      V2 V1 ?child not if newfile then
      ( ... srcid dstid ) V1 rot V3 copyfile then
  loop 2rdrop rdrop ;
: listdir ( dirid fs -- )
  r! children 0 do V1 info nip nip stype nl> loop rdrop ;

: newfs ( <pointers to all methods in reverse order> tgtdrv -- fs )
  here# >r 0 ( files ) , , 7 0 do , loop r> ;

: loadpath ( path -- ) ?progress> openpath ['] interpret swap exec< endunit ;
: f<< word loadpath ;
: exec<< word openpath exec< ;

:> [compile] " compile lookup# ;
:> [rcompile] " lookup# ;
compiling p"
:> [compile] p" compile open ;
:> [rcompile] p" open ;
compiling f"

:realias loadunit ( str -- )
  bootfs not if (wnf) then ".fs" strcat loadpath ;
