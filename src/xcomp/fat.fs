needs lib/bm lib/struct lib/str io/stream io/secwin io/drvstr fs/core
unitalias io/drvstr dirty! dsdirty!
unitalias io/drvstr flush dsflush
unit fs/fat

consts $ffff EOC 32 DIRENTRYSZ 11 NAMESZ 8 EXTIDX 3 EXTSZ $02 ATTR_HIDDEN \
       $10 ATTR_DIR

struct DirEntry
  Byte NAMESZ array name
  fieldb attr
  26 skipto
  fieldwle cluster
  fieldle filesize
endstruct

: lastentry? c@ not ;
: valid? dup lastentry? not swap <>{c#$e5} and ;
: dir? attr ATTR_DIR and bool ;
: hidden? attr ATTR_HIDDEN and bool ;
: iterable? tri valid? | hidden? not | <>{c#'.'} and and ;

\ Just a dummy entry so that we can reference the root directory as a "direntry"
\ It also has the property that lastentry? on it yields true.
create rootdirentry( DIRENTRYSZ allot0
create fnbuf( NAMESZ allot
here const )fnbuf

: fnbufclr fnbuf( NAMESZ SPC cfill ;
: fnbuf! ( name -- )
  fnbufclr dup "." s= over ".." s= or if
    c@+ ( a len ) fnbuf( swap cmove exit then
  fnbuf( swap c@+ 0 do ( dst a )
    c@+ dup '.' = if
      drop nip fnbuf( EXTIDX + else upcase rot c!+ then ( a dst+1 )
    dup )fnbuf = if break then swap loop 2drop ;

extends FS struct FATFS
  field bufcluster \ cluster number of current buf
  field fatstream \ FAT drivestream
  field dirstream \ direntry secwin
  fields fatsecsz secpercluster reservedseccnt FATcnt rootentcnt fatseccnt FATsz
endstruct

\ These words have the same sig: ( fat -- n ) \ A=fat
: RootDirSectors W@A *{>rootentcnt #32} @{>fatsecsz A} /+ ;
: totsec W@A FATcnt *{>FATsz A} ;
: FirstRootDirSecNum totsec +{>reservedseccnt A} ;
: FirstDataSector bi FirstRootDirSecNum | RootDirSectors + ;
: DataSec FirstDataSector -{>fatseccnt A} ;
: CountOfClusters DataSec @{>secpercluster A} / ;
: ClusterSize W@A secpercluster *{>fatsecsz A} ;
: FAT12? CountOfClusters <{& #4085} ;

: dflush ( fs -- ) dirstream dup dsdirty! dsflush ;
: dreframe ( fsec cnt drvstr -- ) dup invalidate DriveStream.tgtdrv reframe ;
: cl# ( n -- ) not ?abort"cluster out of range" ;
: clustersec ( n fs -- sec )
  >r dup 2* r@ fatsecsz r@ FATsz * < cl#
  2- r@ secpercluster * r> FirstDataSector + ;
: _readsector ( sec cnt fs -- ) dirstream r! dreframe 0 r> window 2drop ;
: zerocluster ( cluster fs -- )
  r! clustersec V1 secpercluster V1 dirstream r! dreframe \ V1=fs V2=dirstream
  0 V2 window 4/ 0 fill V1 secpercluster 0 do
    i V2 DriveStream.buf( V2 DriveStream.tgtdrv writesector loop 2rdrop ;

: FAT12@ ( cluster fs -- entry ) >r
  dup dup 2/ + ( cl offset ) dup r@ fatstream window cl# c@ ( cl off lsb )
  swap 1+ r> fatstream window cl# c@ lshift{&#8} or ( cl entry )
  swap and{&#1} if rshift{&#4} else and{&#$fff} then ;
: FAT12! ( entry cluster fs -- ) >r
  dup dup 2/ + swap and{&#1} if ( e off )
    tuck r@ fatstream window cl# W@A c@ ( off e n ) \ A=a
    and{&#$f} lshift{P!#4} or !{Ack} ( off e ) r@ fatstream dsdirty!
    rshift{&#8} swap 1+ r@ fatstream window cl# c!
  else ( e off )
    2dup r@ fatstream window cl# c! ( e off ) r@ fatstream dsdirty!
    1+ r@ fatstream window cl# W@A c@ ( e n ) \ A=a
    and{&#$f0} rshift{P!#8} and{P!#$f} or !{Ac} then
  r> fatstream dsdirty! ;
: FAT16' ( cluster fs -- 'entry ) lshift{P!#1} fatstream window >={&#2} cl# ;
: FAT16@ ( cluster fs -- entry ) FAT16' w@ ;
: FAT16! ( entry cluster fs -- ) r! FAT16' w! r> fatstream dsdirty! ;
: FAT@ ( cluster fs -- entry )
  <{P+4 #2} if 2drop EOC else dup FAT12? if FAT12@ else FAT16@ then then ;
: FAT! ( entry cluster fs -- ) dup FAT12? if FAT12! else FAT16! then ;

: EOC? ( cluster fs -- f ) FAT12? if $ff8 else $fff8 then tuck and = ;

: nextcluster? ( fs -- f )
  dupbi bufcluster | FAT@ swap 2dup EOC? if 2drop 0 else ( cl fs )
    tuck !{>bufcluster k} over clustersec ( fs sec )
    over secpercluster rot _readsector 1 then ;

\ find a free cluster in the FAT
: findfreecluster ( fs -- cluster )
  1 begin ( fs cl ) 1+ 2dup swap FAT@ not until ( fs cl ) nip ;
\ Find a free cluster, and mark it as EOC.
: allocatecluster ( fs -- cluster )
  dup findfreecluster ( fs cl ) tuck EOC swap rot FAT! ( cl ) ;
\ Allocate a free cluster and fill its contents with zeroes
: allocatecluster0 ( fs -- cluster )
  dup allocatecluster tuck swap zerocluster ;

\ Get next FAT entry and if it's EOC, allocate a new one
: FAT@+ ( cluster fs -- entry ) >r
  dup r@ FAT@ ( cl ncl ) dup r@ EOC? if
    drop r@ allocatecluster ( cl ncl ) tuck swap r@ FAT! ( cl ncl )
  else nip then rdrop ;

: _iterdirentry ( off fs -- ?off direntry-or-0 )
  2dup dirstream window if ( off fs a ) nip dip DIRENTRYSZ + | else ( off fs )
    nip dup nextcluster? if 0 swap _iterdirentry else drop 0 then then ;

\ Find current fnbuf( in current dir buffer and return a dir entry.
: findindir ( fs -- direntry-or-0 )
  0 begin ( fs off )
    over _iterdirentry dup while ( fs off a )
    fnbuf( over name NAMESZ c[]= not while ( fs off a ) drop repeat
    ( fs off a ) nip else ( fs 0 ) then nip ;

\ Read specified "direntry" in dirstream buf
: readdir ( direntry fs -- ) >r
  cluster ?dup if \ not root entry
    dup r@ clustersec r@ secpercluster else \ root entry
    0 r@ FirstRootDirSecNum r@ RootDirSectors then ( cluster sec cnt )
  r@ _readsector ( cluster ) r> !{>bufcluster} ;

\ Get direntry address from FS ID "id"
: getdirentry ( id fs -- direntry )
  over if
    dirstream dup DriveStream.tgtdrv fulldrv window cl#
    else 2drop rootdirentry( then ;

\ Get ID for direntry
: getid ( direntry fs -- id )
  r! dirstream W@A DriveStream.buf( - @{>bufsec A} @A{>DriveStream.tgtdrv A}
  +{>fsec A} r> fatsecsz * + ;

: _child ( name dirid fs -- id-or-0 ) >r
  swap fnbuf! r@ getdirentry r@ readdir r@ findindir
  dup if r@ getid then rdrop ;

$e5 const DIRFREE

\ TODO: deallocate the chain before clearing the entry
: _remove ( id fs -- )
  tuck getdirentry ( dirent ) DIRFREE swap c! dflush ;

: _children ( id fs -- ... n )
  r! getdirentry V1 readdir ( ) 0 >r \ V1=fs V2=cnt
  0 begin ( ... off )
    V1 _iterdirentry ?dup while ( ... off entry )
    dup lastentry? not while
    dup iterable? if
      V1 getid swap +{>V2 !#1} else drop then repeat
    ( off entry ) 2drop then
  r> rdrop ;

\ find free dir entry in current buffer
: findfreedirentry ( fs -- direntry )
  0 begin ( fs off ) over _iterdirentry ?dup while ( fs off a )
    dup c@ bi DIRFREE <> | bool and while ( fs off a ) drop repeat
    ( fs off a ) nip nip else ( fs off )
    \ nothing found, we have to extend the chain
    r! allocatecluster0 ( newcl ) r@ bufcluster r@ FAT! ( newcl )
    r@ fatstream dsflush
    r@ nextcluster? cl# r> dirstream DriveStream.buf( then ;

: _newentry ( name dirid fs -- direntry )
  rot fnbuf! tuck getdirentry over readdir ( fs )
  findfreedirentry dup DIRENTRYSZ 0 cfill ( direntry )
  fnbuf( over NAMESZ cmove ( direntry ) ;

: _newfile ( name dirid fs -- id ) r! _newentry r@ dflush r> getid ;

: _makedir ( dirent -- dirent ) $10 over !{>attr} ;

: _newdir ( name dirid fs -- id )
  r! allocatecluster0 >r ( name dirid ) \ V1=fs V2=cluster
  V1 fatstream dsflush V1 _newentry ( dirent ) _makedir ( dirent )
  V2 over to cluster V1 dflush ( dirent )
  V1 getid ( id ) V1 bufcluster >r \ V3=parentcl
  \ Cluster allocated, now let's initialize it with "." and ".."
  V2 V1 clustersec 1 V1 _readsector
  V1 dirstream DriveStream.buf( dup NAMESZ SPC cfill
  '.' over c! _makedir ( id buf )
  V2 over to cluster ( id buf ) DIRENTRYSZ +
  dup NAMESZ SPC cfill '.' over c!+ '.' swap c! ( id buf )
  _makedir ( id buf ) V3 swap to cluster
  2rdrop r> dflush ( id ) ;

NAMESZ 2+ const BUFSZ \ 1 for the '.' and 1 for len
create _buf BUFSZ allot
SPC c, \ always have a SPC suffix
: spcidx ( -- idx ) SPC _buf 1+ BUFSZ cidx not if BUFSZ then ;
: _info ( id fs -- ?dir size name )
  over not if 2drop 1 0 "(root)" exit then
  _buf BUFSZ SPC cfill
  getdirentry dup _buf 1+ EXTIDX cmove ( dirent )
  spcidx ( dirent namelen )
  over ={c+EXTIDX #SPC} if drop else ( dirent namelen )
    over EXTIDX + swap _buf + 1+ '.' swap c!+ ( dir src dst )
    EXTSZ cmove then ( dirent )
  spcidx ( dirent len ) _buf c! ( dirent )
  bi dir? | filesize _buf ;

\ File cursor
extends File struct FATFile
  field clusteridx \ current cluster index, -1=nothing.
  field entryoff
  field fat
  reference drvstr
endstruct

: dirent ( file -- dirent ) bi entryoff | fat getdirentry ;
: cluster0 ( file -- cl ) dirent cluster ;

\ Can't be called with pos >= size
: _place ( file -- a? n-or-0 )
  r! pos V1 fat ClusterSize /mod ( subpos clidx ) \ V1=file
  dup V1 clusteridx = if drop else
    V1 flush @A{>V1} !{>clusteridx Ak} ( clidx )
    V1 cluster0 swap 0 do ( cl ) V1 fat FAT@ loop ( cl )
    V1 fat clustersec V1 fat ClusterSize V1 drvstr dreframe then
  r> drvstr window ;
: _flush drvstr dsflush ;
: _dirty! drvstr dsdirty! ;

: _grow ( file -- )
  r! cluster0 ( cluster0 ) \ V1=file
  \ special case: if cluster0 is zero, we have an empty file. We need to
  \ update its direntry to record the file's first cluster.
  ?dup not if V1 fat allocatecluster then ( cluster0 )
  dup V1 dirent to cluster ( custer0 )
  V1 size V1 fat ClusterSize / ?dup if
    0 do ( cluster ) V1 fat FAT@+ loop then ( cluster )
  drop r> fat fatstream dsflush ;

\ TODO: deallocate truncated FATs if appropriate
: _resize ( sz file -- )
  2dup size = if 2drop exit then >r \ V1=file
  dup @A{>V1} @!{>size A} > if r@ _grow then
  r@ pos r@ size min @A{R} !{>pos A}
  r@ size r@ dirent to filesize r> fat dflush ;

: _newcursor ( fs -- file )
  dup fatstream DriveStream.tgtdrv SecWin.tgtdrv newsecwin ( fs secwin )
  over newcursor
  ['] _place newfilestruct >r
  ['] _dirty! r@ to dirty!
  ['] _resize r@ to resize ['] _flush r@ to flush
  -1 ( clusteridx ) , 0 ( entryoff ) ,
  swap ( fs ) , ( secwin ) newdrivestream drop r> ;

: _open ( id fs -- file )
  dup ?reusefile not if dup _newcursor then ( id fs file )
  >r getdirentry ( dirent ) \ V1=file
  dup V1 fat getid ( dirent entryoff )
  @A{>V1} !{>entryoff A} filesize r@ !{>size} ( )
  @A{>V1} !{>pos A#0} !{>clusteridx A#-1} r> ;

: c+@ here + c@ ;
: w+@ here + wle@ ;
: newfatfs ( drv -- fs )
  \ We read all the FAT header fields to PS, in opposite order
  r! 0 here# rot readsector \ V1=drv
  $16 w+@ $13 w+@ $11 w+@ $10 c+@ $0e w+@ $0d c+@ $0b w+@ ( ... fatsecsz )
  \ Verify that the header makes sense
  dup V1 secsz <> ?abort"invalid FAT sector size" ( )
  V1 newsecwin newdrivestream ( ... dirstream )
  r> newsecwin newdrivestream ( ... dirstream fatstream )
  ['] _remove ['] _newdir ['] _newfile
  ['] _children ['] _open ['] _info ['] _child
  r@ newfs >r ( ... dirstream fatstream fs ) \ V1=fs
  0 ( bufcluster ) , ( fatstream ) , ( dirstream ) , ( ... )
  , , , , , , , ( )
  V1 reservedseccnt V1 FATsz V1 fatstream dreframe r> ;
